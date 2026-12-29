#!/usr/bin/env python3
"""Measure progress against your own disc image and write PROGRESS.md and the README's progress table:  progress.py DISC.bin"""
import filecmp
import json
import os
import subprocess
import sys
import tempfile

from cdidisc import Disc
from compton import Container
from os9mod import Module, symbols

ROOT = os.path.dirname(os.path.dirname(os.path.abspath(__file__)))
# What tools/extract.py turns into ordinary files.
DECODED = set("comptonres.rsrc ARTICLES DICTIONARY TIMELINE TOPICTREE SLIDESHOWS SOUNDS PICTURES "
              "CREDITS MOVIES ANIMATIONS ATLAS.DAT HELP DISCANIMATIONS.RTR "
              "FTimeMachFuture.RTR FTimeMachPast.RTR STimeMachFuture.RTR STimeMachPast.RTR SEARCH ATLAS_LABELS".split())

# Parts of the 3DS port. The finished ones were seen working in the Azahar emulator or the PC test build; see docs/3ds.md.
PORT_DONE = ("main menu, search, topic tree, contents, articles, pictures, videos, animations, slide shows, sounds, "
             "dictionary, atlas, time machine, bookmarks, spoken help, buttons and touch").split(", ")
PORT_LEFT = ["a run on a real console"]


def bar(p):
    return "`%s` %5.1f%%" % ("#" * int(p / 5) + "." * (20 - int(p / 5)), p)


def main():
    disc = Disc(sys.argv[1])
    f = {e.path: disc.read(e) for e in disc.files() if e.size < 1 << 20}
    mods = [Module(f["cdi_cmebcase1"])]
    mods += [Module(f["cdi_cmebcase1"], mods[0].size), Module(f["cdi_bumper"])]
    with tempfile.TemporaryDirectory() as t:
        rep = json.loads(subprocess.run([sys.executable, os.path.join(ROOT, "tools/disasm.py"), sys.argv[1], t],
                                        check=True, capture_output=True, text=True).stdout)
        for d, _, fs in os.walk(t):
            for x in fs:
                a = os.path.join(d, x)
                b = os.path.join(ROOT, "asm", os.path.relpath(a, t))
                if not os.path.exists(b) or not filecmp.cmp(a, b, False):
                    raise SystemExit("asm/ is out of date: %s (rerun tools/disasm.py)" % b)
    total = sum(m.size for m in mods)
    match = sum(rep[m.name]["span"] for m in mods if rep[m.name]["match"])
    code = sum(r["code"] for r in rep.values())
    names = {n for _, n in symbols(f["cdi_cmebcase.stb"])[1]} - {"dataPlace"}
    lines = [l for l in open(os.path.join(ROOT, "docs/functions.tsv")) if l.strip()]
    easy = sum("\tWrapper around" in l or "\tEmpty" in l for l in lines)
    docs = [l.split("\t")[0] for l in lines]
    assert set(docs) <= names and len(set(docs)) == len(docs), set(docs) - names
    vf = Container(disc).files
    sect = sum(x.count for x in vf)
    dec = sum(x.count for x in vf if x.name in DECODED)
    m, d, a = 100 * match / total, 100 * len(docs) / len(names), 100 * dec / sect
    port = 100 * len(PORT_DONE) / len(PORT_DONE + PORT_LEFT)
    out = ["# Progress", "", "Written by `tools/progress.py` from a real disc image; do not edit by hand.", "",
           "| Goal | Progress | Measured as |", "|---|---|---|",
           "| **Overall** | %s | plain average of the next three rows |" % bar((m + d + a) / 3),
           "| Disassembly | %s | %s of %s bytes in modules that rebuild byte for byte |" % (bar(m), f"{match:,}", f"{total:,}"),
           "| Understanding | %s | %d of %d named functions described in [functions.tsv](docs/functions.tsv); "
           "%d of those are trivial (system call wrappers, empty methods) |" % (bar(d), len(docs), len(names), easy),
           "| Assets | %s | %s of %s `COMPTON` sectors in files the extractor decodes |"
           % (bar(a), f"{dec:,}", f"{sect:,}"),
           "| 3DS port (`.3dsx`) | %s | %d of %d parts work, in an emulator; left: %s |" % (bar(port), len(PORT_DONE), len(PORT_DONE + PORT_LEFT), ", ".join(PORT_LEFT)), "",
           "## Modules", "", "| Module | Size | Matching | Code | Data | Raw bytes left in code |", "|---|--:|--:|--:|--:|--:|"]
    for x in mods:
        r = rep[x.name]
        out.append("| `%s` | %s | %.1f%% | %s | %s | %d |" % (x.name, f"{x.size:,}", 100 * r["span"] / x.size
                   if r["match"] else 0, f"{r['code']:,}", f"{r['data']:,}", r["raw"]))
    out += ["", "Header parity and CRC are computed by `tools/build.py`, not copied. Bytes kept as raw words are "
            "instructions GNU as would encode differently; the instruction is in the comment.", "",
            "\"Matching\" does not mean \"understood\". The function names come from the symbol file on the disc, "
            "so the Understanding row matters more. It counts functions with a one-line description, written from reading "
            "the code, some of it only in outline. None has been checked by running the program.", "",
            "## Asset files", "", "| File | Sectors | Extracted |", "|---|--:|---|"]
    out += ["| `%s` | %s | %s |" % (x.name, f"{x.count:,}", "yes" if x.name in DECODED else
            "no") for x in vf]
    open(os.path.join(ROOT, "PROGRESS.md"), "w").write("\n".join(out) + "\n")
    readme = os.path.join(ROOT, "README.md")
    head, rest = open(readme).read().split("<!-- progress -->\n", 1)
    tail = rest.split("<!-- /progress -->\n", 1)[1]
    rows = [r.rsplit(" | ", 1)[0] + " |" for r in out[out.index("| Goal | Progress | Measured as |") + 2:][:5]]
    table = "\n".join(["| Goal | Progress |", "|---|---|"] + rows)
    open(readme, "w").write(head + "<!-- progress -->\n" + table + "\n<!-- /progress -->\n" + tail)
    print("overall %.1f  disassembly %.1f  understanding %.1f  assets %.1f  code %d" % ((m + d + a) / 3, m, d, a, code))


if __name__ == "__main__":
    main()
