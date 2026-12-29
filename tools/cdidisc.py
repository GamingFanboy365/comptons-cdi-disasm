"""Read-only access to a raw (2352 bytes/sector) CD-i track: label, directories, sectors."""
import mmap
import os
import struct
import subprocess
import tempfile
from collections import namedtuple
from contextlib import contextmanager

RAW = 2352
SYNC = b"\x00" + b"\xff" * 10 + b"\x00"
# Submode bits
EOR, VIDEO, AUDIO, DATA, TRIGGER, FORM2, REALTIME, EOF = (1 << i for i in range(8))

Entry = namedtuple("Entry", "path lba size date flags interleave group user attr filenum is_dir")


class Disc:
    def __init__(self, path):
        self._f = open(path, "rb")
        self.m = mmap.mmap(self._f.fileno(), 0, access=mmap.ACCESS_READ)
        if self.m[:12] != SYNC:
            raise ValueError("not a raw 2352-byte/sector image (use chdman extractcd on a CHD)")
        self.sectors = len(self.m) // RAW
        label = self.data(16)
        if label[1:6] != b"CD-I ":
            raise ValueError("sector 16 is not a CD-i disc label")
        self.label = label

    def sub(self, lba):
        """(file, channel, submode, coding)"""
        o = lba * RAW + 16
        return tuple(self.m[o:o + 4])

    def data(self, lba):
        o = lba * RAW
        n = 2324 if self.m[o + 18] & FORM2 else 2048
        return self.m[o + 24:o + 24 + n]

    def block(self, lba):
        o = lba * RAW + 24
        return self.m[o:o + 2048]

    def text(self, off, n):
        return self.label[off:off + n].split(b"\0")[0].decode("latin1").strip()

    def path_table(self):
        size, = struct.unpack_from(">I", self.label, 0x88)
        lba, = struct.unpack_from(">I", self.label, 0x94)
        raw = b"".join(self.block(lba + i) for i in range((size + 2047) // 2048))[:size]
        out, p = [], 0
        while p < size and raw[p]:
            n = raw[p]
            loc, parent = struct.unpack_from(">IH", raw, p + 2)
            out.append((raw[p + 8:p + 8 + n].decode("latin1"), loc, parent))
            p += 8 + n + (n & 1)
        return out

    def _read_dir(self, lba, prefix):
        size = None
        i = 0
        while size is None or i * 2048 < size:
            b = self.block(lba + i)
            i += 1
            p = 0
            while p < 2048 and b[p]:
                r = b[p:p + b[p]]
                loc, = struct.unpack_from(">I", r, 6)
                sz, = struct.unpack_from(">I", r, 14)
                if size is None:
                    size = sz  # first record describes this directory
                nlen = r[32]
                name = r[33:33 + nlen]
                q = 33 + nlen + (1 - nlen % 2)
                group, user, attr = struct.unpack_from(">HHH", r, q)
                yield name, Entry(prefix + name.decode("latin1"), loc, sz, tuple(r[18:24]),
                                  r[25], (r[26], r[27]), group, user, attr, r[q + 8],
                                  bool(attr & 0x8000))
                p += b[p]

    def files(self):
        root = self.path_table()[0][1]
        todo, out = [(root, "")], []
        while todo:
            lba, prefix = todo.pop(0)
            for name, e in self._read_dir(lba, prefix):
                if name in (b"\0", b"\1"):
                    continue
                out.append(e)
                if e.is_dir:
                    todo.append((e.lba, e.path + "/"))
        return out

    def read(self, e):
        """File contents as CD-RTOS sees them: 2048 bytes per sector, cut to size."""
        n = (e.size + 2047) // 2048
        return b"".join(self.block(e.lba + i) for i in range(n))[:e.size]


@contextmanager
def raw_image(path):
    """Path of a raw .bin for a .bin or, through MAME's chdman, a .chd."""
    if not path.lower().endswith(".chd"):
        yield path
        return
    with tempfile.TemporaryDirectory() as t:
        b = os.path.join(t, "d.bin")
        subprocess.run(["chdman", "extractcd", "-i", path, "-o", b + ".cue", "-ob", b], check=True,
                       stdout=subprocess.DEVNULL, stderr=subprocess.DEVNULL)
        yield b
