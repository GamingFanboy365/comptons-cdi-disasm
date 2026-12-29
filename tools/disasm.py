#!/usr/bin/env python3
"""Disassemble the CD-i modules into sources that GNU as turns back into the same bytes.

    disasm.py DISC.bin OUTDIR        write OUTDIR/<module>/*.s, assemble, compare
"""
import collections
import json
import os
import re
import struct
import subprocess
import sys
import tempfile

import capstone
from capstone import m68k as M

from build import AS, build
from cdidisc import Disc
from os9mod import SYSCALLS, A5World, Module, symbols

RUNS = [  # names for stretches of plain functions, by first symbol
    ("_cstart", "crt0"), ("ss_abort", "cdi_glue"), ("next_tok", "csd"), ("mv_abort", "mpeg_glue"),
    ("AsmProject", "asm_graphics"), ("_DataInit", "a5init"), ("movstr", "os9lib"),
    ("SetFontColor", None), ("main", "main"), ("__nw", None), ("NewRecHFill", "mapdraw"),
    ("SignalHandler", "signal"), ("LctInitGlobals", None), ("RTRread", "toolbox"),
]


# Our names, not the disc's: cdi_coresys has no symbols. SetStat 0x999 passes the call number in d2.
DRIVER_ENTRIES = ["Init", "SetStat", "GetStat", "Terminate"]
DRIVER_CALLS = ("GetEvent PeekEvent FlushEvents PostEvent UngetEvent IsPtrStillDown GetPtr StartPolling StopPolling "
                "StartCursorAnim StopCursorAnim StartCursorLess StopCursorLess ConstrainRect SetPointerSpeed "
                "StartRecording StopJournal GetJournalCount StartPlayback").split()


def esc(b):
    return "".join(chr(c) if 32 <= c < 127 and c not in (34, 92) else "\\%03o" % c for c in b)


class Dis:
    def __init__(self, mod, seeds, names, a5=None, data=(), end=None):
        self.m, self.d, self.names, self.a5 = mod, mod.d, names, a5
        self.end = end or mod.size - 3
        self.lo = 0x30 + 24 if mod.type == 1 else 0x30
        self.data = data
        self.cs = capstone.Cs(capstone.CS_ARCH_M68K, capstone.CS_MODE_M68K_000)
        self.cs.detail = True
        self.ins, self.refs, self.tables = {}, collections.defaultdict(set), {}
        self.walk(seeds)

    def isdata(self, a):
        return not self.lo <= a < self.end or any(s <= a < e for s, e in self.data)

    def decode(self, a):
        if self.d[a:a + 2] == b"\x4e\x40":  # trap #0 + call number
            return 4, "sys", None
        i = next(self.cs.disasm(self.d[a:a + 10], a), None)
        return (i.size, i.mnemonic, i) if i and i.id else None

    def walk(self, seeds):
        todo = list(seeds)
        while todo:
            a = todo.pop()
            while a not in self.ins and not self.isdata(a) and not a & 1:
                r = self.decode(a)
                if not r:
                    break
                n, mn, i = r
                self.ins[a] = r
                w = struct.unpack_from(">H", self.d, a)[0]
                t = self.target(a, w)
                if t is not None and not self.isdata(t):
                    self.refs[t].add(a)
                    todo.append(t)
                todo += self.switch(a, w)
                for x in self.constant_call(a, w):
                    self.refs[x].add(a)
                    todo.append(x)
                p = self.pcref(a)
                if p is not None and p not in self.names:
                    self.refs[p].add(a)
                if w in (0x4E75, 0x4E73, 0x4E77) or w & 0xFF00 == 0x6000 or w & 0xFFC0 == 0x4EC0:
                    break
                a += n
        # Drop decodes that start inside another instruction reached earlier.
        last = 0
        for a in sorted(self.ins):
            if a < last:
                del self.ins[a]
            else:
                last = a + self.ins[a][0]

    def constant_call(self, a, w):
        """`move.l #off,Rn / jsr d8(pc,Rn.l)`: the far-call idiom of the bumper's compiler."""
        if w != 0x4EBB or not self.d[a + 2] & 8:
            return []
        r = self.d[a + 2] >> 4
        for p in range(a - 6, max(a - 24, self.lo), -2):
            op, = struct.unpack_from(">H", self.d, p)
            if op == (0x207C | (r & 7) << 9 if r & 8 else 0x203C | r << 9):
                t = a + 2 + struct.unpack_from(">b", self.d, a + 3)[0] + struct.unpack_from(">i", self.d, p + 2)[0]
                return [t] if self.lo <= t < self.end and not t & 1 else []
        return []

    def sweep(self):
        """For modules without symbols: accept unreached stretches after an rts that decode
        cleanly from a function prologue to another rts. Heuristic, so only used there."""
        for a in range(self.lo, self.end - 4, 2):
            if a in self.ins or a - 2 not in self.ins and self.d[a - 2:a] != b"\x4e\x75":
                continue
            if self.d[a:a + 2] not in (b"\x48\xe7", b"\x4e\x55", b"\x4e\x56", b"\x2f\x0a", b"\x2f\x07"):
                continue
            p = a
            while p < self.end and self.d[p:p + 2] != b"\x4e\x75" and p not in self.ins:
                r = self.decode(p)
                if not r:
                    break
                p += r[0]
            else:
                self.refs[a].add(a)
                self.walk([a])

    def target(self, a, w):
        """Destination of a direct branch/call."""
        s16 = lambda o: struct.unpack_from(">h", self.d, o)[0]
        if w & 0xF000 == 0x6000:
            b = w & 0xFF
            return a + 2 + (s16(a + 2) if b == 0 else b - 256 if b > 127 else b)
        if w & 0xF0F8 == 0x50C8 or w in (0x4EBA, 0x4EFA):
            return a + 2 + s16(a + 2)
        return None

    def switch(self, a, w):
        """`move.w tbl(pc,d0.w),d0 / jmp base(pc,d0.w)` and direct `jmp (pc,dn)` tables."""
        if w != 0x4EFB:
            return []
        base = a + 2 + struct.unpack_from(">b", self.d, a + 3)[0]
        prev = struct.unpack_from(">HH", self.d, a - 4)
        if prev[0] & 0xF1FF != 0x303B:
            return []
        tbl = a - 2 + struct.unpack_from(">b", self.d, a - 1)[0]
        out, p, lim = [], tbl, self.end
        while p < lim:
            v, = struct.unpack_from(">h", self.d, p)
            t = base + v
            if t & 1 or not self.lo <= t < self.end or abs(v) > 0x2000:
                break
            if t > tbl:
                lim = min(lim, t)
            out.append(t)
            p += 2
        self.tables[tbl] = (base, out)
        for t in out:
            self.refs[t].add(a)
        return out

    # ---- output ----
    def label(self, a):
        return self.names.get(a) or "L%05x" % a

    def pcref(self, a):
        """Address of a (d16,pc) data operand (lea/pea/move)."""
        n, mn, i = self.ins[a]
        w = struct.unpack_from(">H", self.d, a)[0]
        if mn == "sys" or n != 4 or w & 0x3F != 0x3A or w in (0x4EBA, 0x4EFA):
            return None
        t = a + 2 + struct.unpack_from(">h", self.d, a + 2)[0]
        return t if self.lo <= t < self.end else None

    def uses_label(self, a):
        w = struct.unpack_from(">H", self.d, a)[0]
        t = self.target(a, w)
        return (t is not None and (t in self.ins or t in self.names)) or self.pcref(a) is not None

    def text(self, a):
        n, mn, i = self.ins[a]
        d = self.d
        if mn == "sys":
            c, = struct.unpack_from(">H", d, a + 2)
            return "trap #0\n\t.short 0x%02x" % c, SYSCALLS.get(c, "?")
        w = struct.unpack_from(">H", d, a)[0]
        t = self.target(a, w)
        ops, note = i.op_str, None
        if t is not None and (t in self.ins or t in self.names):
            if w & 0xF000 == 0x6000:
                cc = "bra bsr bhi bls bcc bcs bne beq bvc bvs bpl bmi bge blt bgt ble".split()[w >> 8 & 15]
                return "%s.%s %s" % (cc, "s" if w & 0xFF else "w", self.label(t)), None
            if w in (0x4EBA, 0x4EFA):
                return "%s %s(%%pc)" % ("jsr" if w == 0x4EBA else "jmp", self.label(t)), None
            cc = "dbt dbf dbhi dbls dbcc dbcs dbne dbeq dbvc dbvs dbpl dbmi dbge dblt dbgt dble".split()[w >> 8 & 15]
            return "%s d%d,%s" % (cc, w & 7, self.label(t)), None
        p = self.pcref(a)
        if p is not None:
            ops = re.sub(r"\$[0-9a-f]+\(pc\)", lambda _: "@(pc)", ops)
            z = self.d.find(b"\0", p)
            if p not in self.ins and 2 < z - p < 80 and all(31 < c < 127 or c in (10, 13) for c in self.d[p:z]):
                note = '"%s"' % esc(self.d[p:z])
        ops = ops.replace("$", "0x")
        if mn.startswith("moveq"):
            return "moveq #%d,%%d%d" % (w & 0xFF if w & 0xFF < 128 else (w & 0xFF) - 256, w >> 9 & 7), None
        if mn == "exg.l":
            mn = "exg"
        ops = re.sub(r"\b([ad][0-7]|sp|pc|ccr|sr|usp)\b", r"%\1", ops)
        m = re.search(r"(-?)0x([0-9a-f]+)\(%a5\)", ops)
        if self.a5 and m:
            off = int(m.group(2), 16) * (-1 if m.group(1) else 1)
            if off in self.a5.jt:
                ops = ops.replace(m.group(0), "JT.%s(%%a5)" % self.names[self.a5.jt[off]])
            elif off < 0:
                ops = ops.replace(m.group(0), "%s(%%a5)" % self.glob(off))
                s = self.a5.string(off)
                if s and mn.startswith(("pea", "lea")):
                    note = '"%s"' % esc(s.encode("latin1"))
        if p is not None:
            ops = ops.replace("@", self.label(p))
        for v in re.findall(r"#0x([0-9a-f]{8})\b", ops):
            b = bytes.fromhex(v)
            if all(65 <= c <= 122 or c == 32 for c in b):
                note = "'%s'" % b.decode()
        return (mn + " " + ops).strip(), note

    def glob(self, off):
        return self.vt.get(off) or "G.%04x" % -off

    vt = {}

    def lines(self):
        """(address, nbytes, text, note) for the whole span, code and data."""
        a, out = self.lo, []
        tbl_at = {}
        for t, (base, ts) in self.tables.items():
            for k, x in enumerate(ts):
                tbl_at[t + 2 * k] = "%s-%s" % (self.label(x), "(.-%d)" % (t + 2 * k - base))
        while a < self.end:
            if a in self.ins:
                n = self.ins[a][0]
                txt, note = self.text(a)
                out.append((a, n, txt, note, "code"))
                a += n
                continue
            b = a + 1
            while b < self.end and b not in self.ins and b not in self.names and b not in self.refs and b - a < 16 \
                    and b not in tbl_at:
                b += 1
            if a in tbl_at and b - a >= 1:
                b = a + 2
                v, = struct.unpack_from(">h", self.d, a)
                out.append((a, 2, ".short 0x%04x" % (v & 0xFFFF), "switch -> " + tbl_at[a].split("-(")[0], "table"))
            else:
                raw = self.d[a:b]
                txt = ".byte " + ",".join("0x%02x" % c for c in raw)
                note = esc(raw) if sum(32 <= c < 127 for c in raw) > len(raw) * .7 else None
                out.append((a, b - a, txt, note, "data"))
            a = b
        return out


def assemble(text):
    """bytes, or raises with the assembler's own message"""
    with tempfile.TemporaryDirectory() as t:
        s, o, b = (os.path.join(t, x) for x in ("a.s", "a.o", "a.bin"))
        open(s, "w").write(text)
        r = subprocess.run(AS + [s, "-o", o], capture_output=True, text=True)
        if r.returncode:
            return None, r.stderr
        subprocess.run(["m68k-linux-gnu-objcopy", "-O", "binary", "-j", ".text", o, b], check=True)
        return open(b, "rb").read(), ""


SLOT = 24


def probe(d, lines, equ):
    """Which instructions does GNU as encode differently from the original compiler?

    Every instruction without a label operand is assembled in its own fixed-size slot, so a
    wrong or rejected one cannot disturb the rest. Label operands are covered by the
    whole-module comparison in emit()."""
    bad = set()
    todo = [(a, n, t) for a, n, t, _, k in lines if k == "code" and not d.uses_label(a)]
    while True:
        live = [x for x in todo if x[0] not in bad]
        head = equ.count("\n") + 1
        src, at, num = [equ], {}, head + 1
        for i, (a, n, t) in enumerate(live):
            chunk = "\t.org %d\n\t%s" % (i * SLOT, t)
            for q in range(chunk.count("\n") + 1):
                at[num + q] = a
            num += chunk.count("\n") + 1
            src.append(chunk)
        out, err = assemble("\n".join(src) + "\n\t.org %d\n" % (len(live) * SLOT))
        if out is None:
            hit = {at[int(x)] for x in re.findall(r"\.s:(\d+): Error", err) if int(x) in at}
            if not hit:
                raise SystemExit(err[:2000])
            bad |= hit
            continue
        for i, (a, n, t) in enumerate(live):
            if out[i * SLOT:(i + 1) * SLOT].ljust(SLOT, b"\0") != d.d[a:a + n].ljust(SLOT, b"\0"):
                bad.add(a)
        return bad


def file_of(d, names, stem):
    """address -> source file name, grouping by class and by hand-named run"""
    runs, cur, out = dict((a, b) for a, b in RUNS if b), "crt0", []
    for a, n in sorted(names.items()):
        if ".." in n:
            cur = n.split("..")[0]
        elif n in runs:
            cur = runs[n]
        if not out or out[-1][1] != cur:
            out.append((a, cur))
    return out


def header(d):
    """The OS-9 module header, sizes and offsets symbolic where a label exists for them."""
    h = struct.unpack_from(">HHIIIHHHH", d.d)
    out = ["\t.short 0x%04x\t| module sync" % h[0], "\t.short 0x%04x\t| system revision" % h[1],
           "\t.long mod_end-mod_start\t| size", "\t.long 0x%08x\t| owner" % h[3], "\t.long 0x%x\t| name offset" % h[4],
           "\t.short 0x%04x\t| access" % h[5], "\t.short 0x%04x\t| type, language" % h[6],
           "\t.short 0x%04x\t| attributes, revision" % h[7], "\t.short 0x%04x\t| edition" % h[8]]
    out += ["\t.long 0x%08x" % x for x in struct.unpack_from(">5I", d.d, 0x18)]
    out += ["\t.short 0x%04x" % struct.unpack_from(">H", d.d, 0x2C), "\t.short 0\t| header parity, filled in by tools/build.py"]
    if d.lo == 0x48:
        f = struct.unpack_from(">6I", d.d, 0x30)
        ex = "%s-mod_start" % d.names[f[0]] if f[0] in d.names else "0x%x" % f[0]
        for x, c in ((ex, "execution entry"), ("0x%x" % f[1], "exception entry"), ("0x%x" % f[2], "data size"),
                     ("0x%x" % f[3], "stack size"), ("idata-mod_start", "initialised data"),
                     ("irefs-mod_start", "initialised references")):
            out.append("\t.long %s\t| %s" % (x, c))
    return "\n".join(out) + "\n"


def tail(d):
    """Initialised data, then the lists of longs in it that the loader must relocate."""
    r, = struct.unpack_from(">I", d.d, 0x44)
    dest, n = struct.unpack_from(">II", d.d, d.end)
    out = ["idata:", "\t.long 0x%x,%s\t| destination, size" % (dest, "irefs-idata-8" if d.end + 8 + n == r else n)]
    p, body = d.end + 8, d.end + 8
    slots = []
    if d.a5:
        out.append("\t.long 0x%x,0x%x" % struct.unpack_from(">II", d.d, p))
        p += 8
        while p + 8 <= r and d.d[p + 2:p + 4] == b"\x4e\xf9":
            seg, _, f = struct.unpack_from(">HHI", d.d, p)
            slots.append(p + 4 - body)
            out.append("\t.short %d,0x4ef9\t| jmp\n\t.long %s-mod_start" % (seg, d.names[f]))
            p += 8
    raw = lambda a, b: ["\t.byte " + ",".join("0x%02x" % c for c in d.d[i:min(i + 16, b)]) for i in range(a, b, 16)]
    out += raw(p, r) + ["irefs:"]
    end = d.m.size - 3
    if slots:
        hi, k = struct.unpack_from(">HH", d.d, r)
        if (hi, k) == (0, len(slots)) and list(struct.unpack_from(">%dH" % k, d.d, r + 4)) == slots:
            out += ["\t| one entry per jump table slot", "\t.short 0,%d" % k, "\t.set i, 0", "\t.rept %d" % k,
                    "\t.short 12+8*i", "\t.set i, i+1", "\t.endr"]
            r += 4 + 2 * k
    return "\n".join(out + raw(r, end)) + "\n"


def emit(d, outdir, files, equ, aliases):
    lines = d.lines()
    bad = probe(d, lines, equ)
    os.makedirs(outdir, exist_ok=True)
    for f in os.listdir(outdir):
        if f.endswith(".s") or f.endswith(".inc"):
            os.unlink(os.path.join(outdir, f))
    open(os.path.join(outdir, "equates.inc"), "w").write(equ + "\n")
    parts, order, seen = collections.OrderedDict(), [], collections.Counter()
    files = [(d.lo, files[0][1])] + files[1:]
    fi = 0
    stats = collections.Counter()
    cur = None
    for a, n, txt, note, k in lines:
        while fi < len(files) and a >= files[fi][0]:
            base = files[fi][1]
            seen[base] += 1
            cur = base + ("" if seen[base] == 1 else "_%d" % seen[base]) + ".s"
            parts[cur] = []
            fi += 1
        p = parts[cur]
        if a in d.names:
            p.append("")
            for al in aliases.get(a, []):
                p.append("%s:" % al)
            p.append("%s:\t\t\t| 0x%05x" % (d.names[a], a))
        elif a in d.refs:
            p.append("%s:" % d.label(a))
        if a in bad:
            note = txt.replace("\n\t", " ") + (" ; " + note if note else "")
            txt = ".short " + ",".join("0x%04x" % x for x in struct.unpack(">%dH" % (n // 2), d.d[a:a + n]))
            stats["raw"] += n
        stats[k] += n
        p.append("\t" + txt + ("\t| " + note if note else ""))
    for f, p in parts.items():
        open(os.path.join(outdir, f), "w").write("\n".join(p).lstrip("\n") + "\n")
    open(os.path.join(outdir, "header.s"), "w").write(header(d))
    if d.end != d.m.size - 3:
        open(os.path.join(outdir, "idata.s"), "w").write(tail(d))
    names = ["header.s"] + list(parts) + ["idata.s"] * (d.end != d.m.size - 3)
    main = '\t.include "equates.inc"\n\t.text\nmod_start:\n' + "".join('\t.include "%s"\n' % f for f in names)
    main += "\t.byte 0,0,0\t| CRC, filled in by tools/build.py\nmod_end:\n"
    open(os.path.join(outdir, "module.s"), "w").write(main)
    built = build(outdir)
    stats["match"] = built == d.d
    if not stats["match"]:
        stats["first_difference"] = next((i for i, (x, y) in enumerate(zip(built, d.d)) if x != y), min(len(built), len(d.d)))
    stats["span"] = d.m.size
    stats["header_and_tables"] = d.m.size - (d.end - d.lo)
    return dict(stats)


def vtables(w, names):
    """A5 offset -> vtable label: runs of consecutive code pointers"""
    out, items = {}, sorted((o, names[w.jt[v]]) for o, v in w.pointers.items() if v in w.jt)
    base = {"CObject", "CBureaucrat", "CScrollList", "CKeyboard", "CDiscAnimation", "CApplication", "CText"}
    group = []
    def flush():
        if len(group) < 2:
            return
        cls = collections.Counter(n.split("..")[0] for _, n in group if ".." in n)
        own = [c for c, _ in cls.most_common() if c not in base] or [c for c, _ in cls.most_common()]
        lab = "VT." + (own[0] if own else "x")
        while lab in out.values():
            lab += "_"
        out[group[0][0]] = lab
    for o, n in items:
        if group and (o != group[-1][0] + 4 or n in ("CBureaucrat..Dispose", "CObject..Dispose")):
            flush(); group = []
        group.append((o, n))
    flush()
    return out


def main():
    disc, out = Disc(sys.argv[1]), sys.argv[2]
    f = {e.path: disc.read(e) for e in disc.files() if e.size < 1 << 20}
    prog = f["cdi_cmebcase1"]
    report = {}

    mod = Module(prog)
    crc, syms = symbols(f["cdi_cmebcase.stb"])
    assert crc == int.from_bytes(mod.crc, "big"), "symbol table belongs to another build"
    names, aliases = {}, {}
    for a, n in syms:
        if a in names:
            aliases.setdefault(a, []).append(n)
        else:
            names[a] = n
    idata, = struct.unpack_from(">I", mod.d, 0x40)
    packed = {n: a for a, n in syms}["dataPlace"]
    w = A5World(mod, idata, packed)
    d = Dis(mod, [a for a in names if a != packed], names, w, [(packed, w.packed_end)], end=idata)
    d.vt = vtables(w, names)
    used = set()
    for a in d.ins:
        used |= set(re.findall(r"(?:JT|G|VT)\.[\w.]+", d.text(a)[0]))
    inv = {names[a]: o for o, a in w.jt.items()}
    vinv = {v: k for k, v in d.vt.items()}
    equ = ["| A5-relative: JT = jump table slots, VT = C++ vtables, G = globals"]
    for u in sorted(used):
        equ.append("\t.equ %s, %d" % (u, inv[u[3:]] if u[:2] == "JT" else vinv[u] if u[:2] == "VT" else -int(u[2:], 16)))
    report["cdi_cmebcase"] = emit(d, os.path.join(out, "cdi_cmebcase"), file_of(d, names, ""), "\n".join(equ), aliases)
    report["cdi_cmebcase"]["functions"] = len(names) - 1

    off = mod.size
    drv = Module(prog, off)
    # Four self-relative entry points, then code; which call is which is not established.
    tab = struct.unpack_from(">4H", drv.d, drv.exec)
    nm = {drv.exec + x: DRIVER_ENTRIES[k] for k, x in enumerate(tab)}
    # entry1 dispatches 19 functions through a table of word offsets from the table itself.
    ft = 0x136
    fn = [ft + x for x in struct.unpack_from(">19H", drv.d, ft)]
    for k, x in enumerate(fn):
        nm.setdefault(x, DRIVER_CALLS[k])
    nm[0x5DA] = "PointerSpeedDead"  # jumped over by the instruction before it
    dd = Dis(drv, list(nm), nm, None)
    dd.tables = {ft: (ft, fn), drv.exec: (drv.exec, [drv.exec + x for x in tab])}
    dd.sweep()
    report["cdi_coresys"] = emit(dd, os.path.join(out, "cdi_coresys"), [(dd.lo, "driver")], "| no equates", {})
    b = Module(f["cdi_bumper"])
    bi, = struct.unpack_from(">I", b.d, 0x40)
    db = Dis(b, [b.exec], {b.exec: "_cstart"}, None, end=bi)
    db.sweep()
    report["cdi_bumper"] = emit(db, os.path.join(out, "cdi_bumper"), [(db.lo, "bumper")], "| no equates", {})
    json.dump(report, sys.stdout, indent=1)
    print()


if __name__ == "__main__":
    main()
