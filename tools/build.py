#!/usr/bin/env python3
"""Assemble a module directory into an OS-9 module:  build.py asm/cdi_cmebcase OUT

The header parity and the CRC are computed here, not copied from the disc."""
import os
import subprocess
import sys
import tempfile

from os9mod import crc24

AS = ["m68k-linux-gnu-as", "-m68000", "--register-prefix-optional", "--no-warn"]


def build(srcdir):
    with tempfile.TemporaryDirectory() as t:
        o, b = os.path.join(t, "m.o"), os.path.join(t, "m.bin")
        r = subprocess.run(AS + ["-I", srcdir, os.path.join(srcdir, "module.s"), "-o", o], capture_output=True, text=True)
        if r.returncode:
            raise SystemExit(r.stderr[:3000])
        subprocess.run(["m68k-linux-gnu-objcopy", "-O", "binary", "-j", ".text", o, b], check=True)
        m = bytearray(open(b, "rb").read())
    m = m[:int.from_bytes(m[4:8], "big")]  # drop the assembler's section padding
    x = 0xFFFF
    for i in range(0, 0x2E, 2):
        x ^= m[i] << 8 | m[i + 1]
    m[0x2E:0x30] = x.to_bytes(2, "big")
    m[-3:] = crc24(m[:-3]).to_bytes(3, "big")
    return bytes(m)


if __name__ == "__main__":
    open(sys.argv[2], "wb").write(build(sys.argv[1]))
