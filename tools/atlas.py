"""ATLAS.DAT: the vector world map behind the Atlas screen. Coordinates are hundredths of a degree."""
import json
import os
import struct

import numpy as np
from PIL import Image, ImageDraw

# layer number: (name, colour set by CAtlasMap..MapInit, bytes per line record)
LINES = {2: ("coast", (100, 100, 100), 16), 3: ("borders", (180, 180, 180), 16),
         5: ("states", (75, 162, 145), 14), 4: ("rivers", (0, 0, 255), 14)}
LAND, WATER = (240, 240, 170), (155, 215, 255)


class Atlas:
    def __init__(self, data):
        self.b = data
        # seven layers: number, then three (offset, size) pairs: index, detailed lines, simple lines or strings
        self.layer = {x[0]: x[1:] for x in (struct.unpack_from(">7I", data, 16 + 28 * i) for i in range(7))}

    def line(self, at, n):
        """First point in full, then n-1 pairs of signed bytes: change in longitude, in latitude."""
        lon, lat = struct.unpack_from(">2h", self.b, at)
        d = np.frombuffer(self.b, np.int8, 2 * (n - 1), at + 4).reshape(-1, 2).astype(int)
        return np.cumsum(np.vstack([[lon, lat], d]), 0)

    def lines(self, k, simple=False):
        at, size, detail, _, short, _ = self.layer[k]
        rec = LINES[k][2]
        for p in range(at, at + size - rec + 1, rec):
            if rec == 14:
                o, n = struct.unpack_from(">IB", self.b, p)
                box = struct.unpack_from(">4h", self.b, p + 6)
                yield self.line(detail + o, n), box
            else:
                s, o, ns, n = struct.unpack_from(">HIBB", self.b, p)
                box = struct.unpack_from(">4h", self.b, p + 8)
                yield (self.line(short + s, ns) if simple else self.line(detail + o, n)), box

    def water(self):
        """Points from which the program floods the sea and lakes: latitude, longitude, kind, zoom."""
        at, size = self.layer[1][:2]
        return [struct.unpack_from(">2h2b", self.b, p) for p in range(at, at + size - 5, 6)]

    def labels(self):
        """(name, latitude, longitude, kind, zoom level from which it is shown)"""
        at, size, _, _, names, _ = self.layer[0]
        for p in range(at, at + size - 61, 62):
            o, lat, lon, kind, zoom = struct.unpack_from(">H2h2b", self.b, p + 0x36)
            n = self.b[names + o]
            yield self.b[names + o + 1:names + o + 1 + n].decode("mac_roman"), lat, lon, kind, zoom


def flood(wall, seeds):
    """Mask of open pixels connected to any seed; the map wraps around east to west."""
    h, w = wall.shape
    parent, rows = [], []

    def find(i):
        while parent[i] != i:
            parent[i] = parent[parent[i]]
            i = parent[i]
        return i
    prev = []
    for y in range(h):
        e = np.flatnonzero(np.diff(np.concatenate([[1], wall[y].astype(np.int8), [1]])))
        runs = []
        for a, b in e.reshape(-1, 2).tolist():
            runs.append((a, b, len(parent)))
            parent.append(len(parent))
        i = j = 0
        while i < len(prev) and j < len(runs):
            if prev[i][0] < runs[j][1] and runs[j][0] < prev[i][1]:
                parent[find(prev[i][2])] = find(runs[j][2])
            if prev[i][1] < runs[j][1]:
                i += 1
            else:
                j += 1
        if len(runs) > 1 and runs[0][0] == 0 and runs[-1][1] == w:
            parent[find(runs[0][2])] = find(runs[-1][2])
        rows.append(runs)
        prev = runs
    wet = {find(r) for x, y in seeds for a, b, r in rows[y] if a <= x < b}
    out = np.zeros((h, w), bool)
    for y, runs in enumerate(rows):
        for a, b, r in runs:
            if find(r) in wet:
                out[y, a:b] = True
    return out


def render(atlas, w=3600):
    """The whole world on one flat sheet. (The program draws a globe instead.)"""
    s, h = w / 36000, w // 2

    def draw(im, k, colour):
        d = ImageDraw.Draw(im)
        for pts, _ in atlas.lines(k):
            for shift in (-36000, 0, 36000):
                q = [((x + shift + 18000) * s, (9000 - y) * s) for x, y in pts.tolist()]
                if q[0][0] > -w / 4 and q[0][0] < w * 5 / 4:
                    d.line(q, fill=colour)
    wall = Image.new("1", (w, h))
    draw(wall, 2, 1)
    seeds = [(int((lon + 18000) * s) % w, min(h - 1, int((9000 - lat) * s)))
             for lat, lon, _, zoom in atlas.water() if zoom < 7]  # the closest ones only fit a closer view
    wet = flood(np.array(wall), seeds)
    im = Image.fromarray(np.where(wet[..., None], WATER, LAND).astype(np.uint8))
    for k in (3, 5, 4, 2):
        draw(im, k, LINES[k][1])
    return im


def export(data, out):
    a = Atlas(data)
    os.makedirs(out, exist_ok=True)
    feats = []
    for k in LINES:
        for pts, _ in a.lines(k):
            feats.append({"type": "Feature", "properties": {"layer": LINES[k][0]},
                          "geometry": {"type": "LineString", "coordinates": (pts / 100).tolist()}})
    for name, lat, lon, kind, zoom in a.labels():
        feats.append({"type": "Feature", "properties": {"layer": "label", "name": name, "kind": kind, "zoom": zoom},
                      "geometry": {"type": "Point", "coordinates": [lon / 100, lat / 100]}})
    with open(os.path.join(out, "atlas.geojson"), "w", encoding="utf-8") as f:
        json.dump({"type": "FeatureCollection", "features": feats}, f, ensure_ascii=False, separators=(",", ":"))
    render(a).save(os.path.join(out, "world.png"))
    return len(feats)
