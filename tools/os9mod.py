"""OS-9/68000 modules, their symbol modules (.stb), and the Mac-style A5 world used by cdi_cmebcase."""
import struct

SYSCALLS = {  # number: name (OS-9/68000; provenance: docs/formats.md)
    0x00: "F$Link", 0x01: "F$Load", 0x02: "F$UnLink", 0x03: "F$Fork", 0x04: "F$Wait", 0x05: "F$Chain",
    0x06: "F$Exit", 0x07: "F$Mem", 0x08: "F$Send", 0x09: "F$Icpt", 0x0A: "F$Sleep", 0x0B: "F$SSpd",
    0x0C: "F$ID", 0x0D: "F$SPrior", 0x0E: "F$STrap", 0x0F: "F$PErr", 0x10: "F$PrsNam", 0x11: "F$CmpNam",
    0x15: "F$Time", 0x17: "F$CRC", 0x18: "F$GPrDsc", 0x1A: "F$GModDr", 0x1B: "F$CpyMem", 0x1D: "F$UnLoad",
    0x1F: "F$GPrDBT", 0x21: "F$TLink", 0x25: "F$DatMod", 0x26: "F$SetCRC", 0x27: "F$SetSys",
    0x28: "F$SRqMem", 0x29: "F$SRtMem", 0x2A: "F$IRQ",
    0x80: "I$Attach", 0x81: "I$Detach", 0x82: "I$Dup", 0x83: "I$Create", 0x84: "I$Open", 0x85: "I$MakDir",
    0x86: "I$ChgDir", 0x87: "I$Delete", 0x88: "I$Seek", 0x89: "I$Read", 0x8A: "I$Write", 0x8B: "I$ReadLn",
    0x8C: "I$WritLn", 0x8D: "I$GetStt", 0x8E: "I$SetStt", 0x8F: "I$Close",
    0x56: "F$Alarm (number not confirmed by a source)",
}


def crc24(data):
    """OS-9 module CRC over everything but the last 3 bytes, as stored (complemented)."""
    crc = 0xFFFFFF
    for b in data:
        crc ^= b << 16
        for _ in range(8):
            crc = ((crc << 1) ^ 0x800063 if crc & 0x800000 else crc << 1) & 0xFFFFFF
    return crc ^ 0xFFFFFF


class Module:
    def __init__(self, data, off=0):
        size, self.owner, name = struct.unpack_from(">III", data, off + 4)
        self.d = data[off:off + size]
        if self.d[:2] != b"\x4a\xfc":
            raise ValueError("no module sync at 0x%x" % off)
        x = 0
        for w in struct.unpack(">24H", self.d[:48]):
            x ^= w
        self.parity_ok = x == 0xFFFF
        self.size = size
        self.name = self.d[name:self.d.index(b"\0", name)].decode()
        self.type, self.lang, self.attr, self.rev = self.d[18:22]
        self.edit, = struct.unpack_from(">H", self.d, 22)
        self.exec, = struct.unpack_from(">I", self.d, 48)
        self.crc = self.d[-3:]

    def crc_ok(self):
        return crc24(self.d[:-3]).to_bytes(3, "big") == self.crc


def symbols(stb):
    """(crc of the module described, [(address, name)])"""
    crc, off, n = struct.unpack_from(">III", stb, 0x44)
    out = []
    for i in range(n):
        v, _t, p = struct.unpack_from(">IHI", stb, off + i * 10)
        out.append((v, stb[p:stb.index(b"\0", p)].decode()))
    return crc, out


class A5World:
    """Jump table (positive A5 offsets) and unpacked globals (negative) of cdi_cmebcase."""

    def __init__(self, mod, idata, packed):
        d = mod.d
        _, n = struct.unpack_from(">II", d, idata)
        body = d[idata + 8:idata + 8 + n]
        self.jt = {}
        for o in range(8, len(body) - 7, 8):
            seg, op, addr = struct.unpack_from(">HHI", body, o)
            if op == 0x4EF9:
                self.jt[32 + o - 8 + 2] = addr
        # Packed globals: mirrors _DataInit at 0x1c14 (a classic Mac MPW-style %A5Init blob).
        size, dest, count = struct.unpack_from(">IIH", d, packed)
        assert dest == 0
        p = packed + 12
        mem = bytearray(size)
        self.pointers = {}  # A5 offset of a long holding (A5 + value): value
        for _ in range(count):
            c = d[p]
            ln, p = c & 15, p + 1
            if c & 0x10:
                ln, p = ln << 8 | d[p], p + 1
                if ln & 0x800:
                    ln, p = (ln & 0x7FF) << 8 | d[p], p + 1
            assert not c & 0x80, "repeat counts are parsed but ignored by _DataInit"
            at, p = d[p] << 8 | d[p + 1], p + 2
            if at & 0x8000:
                at, p = (at & 0x7FFF) << 8 | d[p], p + 1
            if c & 0x20:
                n = 4 if ln > 2 else max(ln, 1)
                v = int.from_bytes(mem[at:at + n], "big") + int.from_bytes(d[p:p + ln], "big")
                mem[at:at + n] = (v & (1 << 8 * n) - 1).to_bytes(n, "big")
                p += ln
            else:
                mem[at:at + ln] = d[p:p + ln]
                p += ln
            if c & 0x40:
                self.pointers[at - size] = struct.unpack_from(">i", mem, at)[0]
        self.size, self.mem, self.packed_end = size, bytes(mem), p

    def string(self, off):
        """C string at a negative A5 offset, or None if it does not look like text."""
        i = off + self.size
        if not 0 <= i < self.size:
            return None
        s = self.mem[i:self.mem.find(b"\0", i)]
        return s.decode("latin1") if len(s) > 2 and all(31 < c < 127 or c in (10, 13) for c in s) else None
