#!/usr/bin/env python3
"""Looks for mistakes that an emulator forgives and a real 3DS does not. See docs/hardware-checklist.md.

    python3 3ds/check_hardware.py
"""
import re
import sys
from pathlib import Path

HERE = Path(__file__).resolve().parent
PLATFORM = "main_3ds.c"                 # the only file that may talk to the console


def bare(text):
    """The code without comments and strings, line numbers kept."""
    pattern = r'//[^\n]*|/\*.*?\*/|"(?:\\.|[^"\\\n])*"'
    return re.sub(pattern, lambda m: re.sub(r"[^\n]", " ", m[0]), text, flags=re.S)


def check(files, makefile, binary=b""):
    bad = []

    def forbid(name, code, pattern, why):
        for m in re.finditer(pattern, code):
            bad.append(f"{name}:{code.count(chr(10), 0, m.start()) + 1}: {why}")

    for name, text in files.items():
        code = bare(text)
        if name != PLATFORM and "<3ds.h>" in text:
            bad.append(f"{name}: only {PLATFORM} may include 3ds.h, so everything else can be tested without a console")
        forbid(name, code, r"\bsvcCreateThread\s*\(", "raw threads break newlib; use threadCreate")
        forbid(name, code, r"\bthreadCreate\s*\(", "this port has no threads; adding one needs volatile or locks, and new entries in the checklist")
        forbid(name, code, r"\b(aptExit|srvExit|hidExit|fsExit|gspExit)\s*\(", "libctru does this itself on exit")
        forbid(name, code, r"(?<!while \()\baptMainLoop\s*\(", "use it only as the condition of a loop, or closing from HOME hangs")
        forbid(name, code, r"\bsvcSleepThread\s*\(", "a sleep in the main loop starves the sound") if name != PLATFORM else None
        forbid(name, code, r"\*\s*\(\s*(?:u32|u64|s32|uint32_t)\s*\*\s*\)", "reads a long through a cast; it may not be aligned. Use rd32/wr32 or memcpy")

    main = bare(files[PLATFORM])

    def need(pattern, why):
        if not re.search(pattern, main):
            bad.append(f"{PLATFORM}: {why}")

    need(r"while\s*\(aptMainLoop\(\)\)", "no main loop on aptMainLoop")
    need(r"R_FAILED\(ndspInit\(\)\)", "ndspInit fails on consoles without the DSP firmware file; its result must be checked")
    need(r"samples\s*=\s*linearAlloc", "the DSP can only read linear memory")
    need(r"DSP_FlushDataCache[^;]*;\s*ndspChnWaveBufAdd", "flush each sound buffer before queueing it, or it crackles")
    need(r"gfxFlushBuffers\(\)", "flush the screen buffers, or parts stay black")
    need(r"osSetSpeedupEnable\(true\)", "ask for the New 3DS's full speed")
    size = re.search(r"__stacksize__\s*=\s*(\d+)\s*\*\s*1024", main)
    if not size or int(size[1]) < 128:
        bad.append(f"{PLATFORM}: set __stacksize__ to at least 128 KB")
    if re.search(r"gfxExit\(\);.*\b(gspWait|gfxFlush|hidScan)", main, re.S):
        bad.append(f"{PLATFORM}: uses the screen after gfxExit")
    ends = re.search(r"sound_close\(\);.*gfxExit\(\);", main, re.S)
    if not ends:
        bad.append(f"{PLATFORM}: close the sound before the screen")

    for flag, why in (("-Werror=return-type", "a missing return runs on into other code"),
                      ("-Werror=frame-larger-than", "big local arrays overflow the console's stack"),
                      ("-mno-unaligned-access", "keeps the compiler from making unaligned reads"),
                      ("-mword-relocations", "a .3dsx needs it to be moved in memory"),
                      ("-march=armv6k", "the console's processor")):
        if flag not in makefile:
            bad.append(f"Makefile: {flag} is missing: {why}")
    if re.search(r"\s-w\s", makefile):
        bad.append("Makefile: -w hides the warnings that matter")
    if b"HANG: waited" in binary:
        bad.append("comptons.3dsx: this is a HWTEST build; run make clean and make before giving it out")
    return bad


if __name__ == "__main__":
    built = HERE / "comptons.3dsx"
    found = check({p.name: p.read_text() for p in sorted((HERE / "source").glob("*.[ch]"))},
                  (HERE / "Makefile").read_text(), built.read_bytes() if built.exists() else b"")
    print("\n".join(found) or "No known hardware traps found.")
    sys.exit(bool(found))
