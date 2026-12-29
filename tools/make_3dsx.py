#!/usr/bin/env python3
"""Put your own disc's files inside the 3DS port, as one file for the Homebrew Launcher.

    make_3dsx.py DISC comptons.3dsx OUT.3dsx       (or a folder's name instead of OUT.3dsx, to look at the files)

DISC is your own dump: a raw .bin, or a .chd if MAME's chdman is installed. OUT.3dsx is about 710 MB. It contains the
encyclopedia, so keep it to yourself.

The files keep the disc's own names and structure; the disc's COMPTON file is a file system of its own, so it becomes a folder.
In files marked S in index.txt every sector is stored as 4 bytes of subheader (file, channel, submode, coding) and 2324 of data.
"""
import os
import struct
import sys

from cdidisc import Disc, raw_image
from compton import Container

STREAMS = {"bumper.rtf"}                                 # played from the disc in real time, so its sector types matter
SECTOR = 4 + 2324


def layout(disc):
    """(path, size, function giving the contents in pieces) for every file, and the index the port reads."""
    out, index = [], []

    def sectors(lba, count):
        def pieces():
            for i in range(lba, lba + count, 512):
                n = min(512, lba + count - i)
                yield b"".join(disc.m[s * 2352 + 20:s * 2352 + 20 + SECTOR] for s in range(i, i + n))
        return pieces

    def stream(path, lba, count):
        out.append((path, count * SECTOR, sectors(lba, count)))
        index.append("S %d %d %s" % (lba, count, path))

    for e in disc.files():
        if e.path == "COMPTON":
            c = Container(disc)
            index.append("D %d %d COMPTON" % (e.lba, e.size))
            stream("COMPTON/_directory", e.lba, c.files[0].start)
            for f in c.files:
                stream("COMPTON/" + f.name, e.lba + f.start, f.count)
        elif e.path in STREAMS:
            stream(e.path, e.lba, (e.size + 2047) // 2048)
        else:
            out.append((e.path, e.size, lambda e=e: [disc.read(e)]))
            index.append("P %d %d %s" % (e.lba, e.size, e.path))
    text = ("\n".join(index) + "\n").encode()
    return [("index.txt", len(text), lambda: [text])] + out


def align(n, a):
    return (n + a - 1) // a * a


def buckets(n):
    """The number of hash buckets the console's own tools choose for n entries."""
    if n < 3:
        return 3
    if n < 19:
        return n | 1
    while any(n % p == 0 for p in (2, 3, 5, 7, 11, 13, 17)):
        n += 1
    return n


def romfs(files):
    """Header and tables of a RomFS (its level 3, as a .3dsx holds it), and the position of each file's data."""
    none = 0xFFFFFFFF
    dirs = [""] + sorted({os.path.dirname(p) for p, _, _ in files} - {""})
    assert all("/" not in d for d in dirs)
    enc = lambda s: s.encode("utf-16-le")

    def offsets(names, head):
        at, res = 0, []
        for n in names:
            res.append(at)
            at += head + align(len(enc(n)), 4)
        return res, at

    def hashed(parent, name):
        h = parent ^ 123456789
        for c in struct.unpack("<%dH" % len(name), enc(name)):
            h = ((h >> 5 | h << 27) & none) ^ c
        return h

    dpos, dsize = offsets(dirs, 24)
    files = sorted(files, key=lambda f: (dirs.index(os.path.dirname(f[0])), f[0]))
    names = [os.path.basename(f[0]) for f in files]
    fpos, fsize = offsets(names, 32)
    parent = [dirs.index(os.path.dirname(f[0])) for f in files]
    dhash, fhash = [none] * buckets(len(dirs)), [none] * buckets(len(files))
    dtab, ftab, data = b"", b"", []
    for i, n in enumerate(dirs):
        first = next((fpos[k] for k in range(len(files)) if parent[k] == i), none)
        sibling = dpos[i + 1] if 0 < i < len(dirs) - 1 else none
        child = dpos[1] if i == 0 and len(dirs) > 1 else none
        b = hashed(0, n) % len(dhash)
        dtab += struct.pack("<6I", 0, sibling, child, first, dhash[b], len(enc(n))) + enc(n).ljust(align(len(enc(n)), 4), b"\0")
        dhash[b] = dpos[i]
    at = 0
    for i, n in enumerate(names):
        at = align(at, 16)
        sibling = fpos[i + 1] if i + 1 < len(files) and parent[i + 1] == parent[i] else none
        b = hashed(dpos[parent[i]], n) % len(fhash)
        ftab += struct.pack("<IIQQII", dpos[parent[i]], sibling, at, files[i][1], fhash[b], len(enc(n)))
        ftab += enc(n).ljust(align(len(enc(n)), 4), b"\0")
        fhash[b] = fpos[i]
        data.append(at)
        at += files[i][1]
    assert len(dtab) == dsize and len(ftab) == fsize
    parts, head, pos = [struct.pack("<%dI" % len(dhash), *dhash), dtab, struct.pack("<%dI" % len(fhash), *fhash), ftab], [], 0x28
    for p in parts:
        head += [pos, len(p)]
        pos += len(p)
    start = align(pos, 16)
    table = (struct.pack("<10I", 0x28, *head, start) + b"".join(parts)).ljust(start, b"\0")
    return table, [(start + d, f) for d, f in zip(data, files)]


def main():
    if len(sys.argv) != 4:
        raise SystemExit(__doc__)
    disc_path, base_path, out = sys.argv[1:]
    base = open(base_path, "rb").read()
    if base[:4] != b"3DSX" or struct.unpack_from("<H", base, 4)[0] < 44:
        raise SystemExit("%s is not the 3DS port" % base_path)
    old, = struct.unpack_from("<I", base, 0x28)
    base = base[:old] if old else base                   # packed before: replace the old files
    if os.path.exists(out) and os.path.samefile(out, base_path):
        raise SystemExit("give the packed file another name")
    with raw_image(disc_path) as image:
        files = layout(Disc(image))
        if not out.lower().endswith(".3dsx"):
            for path, _, pieces in files:
                os.makedirs(os.path.dirname(os.path.join(out, path)), exist_ok=True)
                with open(os.path.join(out, path), "wb") as f:
                    f.writelines(pieces())
            return
        table, places = romfs(files)
        at = align(len(base), 4096)
        with open(out, "wb") as f:
            f.write(base[:0x28] + struct.pack("<I", at) + base[0x2C:])
            f.seek(at)
            f.write(table)
            for pos, (path, size, pieces) in places:
                f.seek(at + pos)
                f.writelines(pieces())
                if f.tell() != at + pos + size:
                    raise SystemExit("%s: the disc image is cut short" % path)
                print("%11s  %s" % (f"{size:,}", path))
            print("%11s  %s" % (f"{f.tell():,}", out))


if __name__ == "__main__":
    main()
