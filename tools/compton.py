"""The COMPTON container: a flat filesystem of its own, holding page-structured databases."""
import struct
from collections import namedtuple

VFile = namedtuple("VFile", "name start count")
Page = 2048


class Container:
    def __init__(self, disc):
        self.disc = disc
        e = next(x for x in disc.files() if x.path == "COMPTON")
        self.base, self.count = e.lba, (e.size + 2047) // 2048
        b = disc.block(self.base)
        ents = []
        for i in range(32):  # CVirtualFile..IVirtualFile copies 32 * 36 bytes
            name = b[i * 36:i * 36 + 32].split(b"\0")[0].decode("latin1")
            if name:
                ents.append((name, struct.unpack_from(">I", b, i * 36 + 32)[0]))
        ends = [s for _, s in ents[1:]] + [self.count]
        self.files = [VFile(n, s, e - s) for (n, s), e in zip(ents, ends)]

    def __getitem__(self, name):
        return next(f for f in self.files if f.name == name)

    def block(self, f, i):
        return self.disc.block(self.base + f.start + i)

    def sub(self, f, i):
        return self.disc.sub(self.base + f.start + i)

    def data(self, f, i):
        return self.disc.data(self.base + f.start + i)


class Database:
    """Header page, then doubly linked records packed into 2 KB pages, sorted by key."""

    def __init__(self, c, f):
        self.c, self.f = c, f
        h = c.block(f, 0)
        self.version = h[0]
        self.name = h[2:18].split(b"\0")[0].decode()
        self.date = h[0x10:0x22].strip(b"\0").decode("latin1")
        self.first, self.last, self.hash_page, self.hash_pages = struct.unpack_from(">4I", h, 0x26)
        self.data_at, self.data_count, self.records = struct.unpack_from(">HII", h, 0x40)

    def __iter__(self):
        return self.scan(self.first, self.last)

    def scan(self, first, last):
        """Records on index pages first to last."""
        for p in range(first, last + 1):
            b = self.c.block(self.f, p)
            n, page = struct.unpack_from(">HI", b, 0)
            o = 2
            for k in range(n):
                nxt = struct.unpack_from(">IHIHIHHH", b, o)
                yield Record(p, k, b[o:o + nxt[7]], nxt)
                o += nxt[7]


class Record:
    def __init__(self, page, slot, raw, h):
        self.page, self.slot, self.raw = page, slot, raw
        self.own, self.next, self.prev = (h[0], h[1]), (h[2], h[3]), (h[4], h[5])
        self.key = raw[h[6]:].split(b"\0")[0].decode("mac_roman") if h[6] < len(raw) else ""
        self.body = raw[22:h[6]]
        self.sector, self.nsect = struct.unpack_from(">II", raw, 22)
