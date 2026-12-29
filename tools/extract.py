#!/usr/bin/env python3
"""Bring-your-own-ROM asset extractor for Compton's Interactive Encyclopedia (CD-i, 1995).

    extract.py DISC OUTDIR [what ...]

DISC is your own dump: a raw .bin, or a .chd if MAME's chdman is installed.
what: files text pictures sounds slideshows movies resources atlas   (default: all)
Movies become .mp4 when ffmpeg is installed, otherwise numbered PNG frames and a .wav.
"""
import os
import re
import shutil
import struct
import subprocess
import sys
import tempfile
import wave
from multiprocessing import Pool

import numpy as np
from PIL import Image

from cdicodecs import dyuv_rgb, rl7, unpack_bw, unpack_dyuv, xa_mono
import atlas
from cdidisc import AUDIO, VIDEO, Disc
from compton import Container, Database

RATE = 18900
DISC = C = None


def init(path):
    global DISC, C
    DISC = Disc(path)
    C = Container(DISC)


def safe(s, n=80):
    return re.sub(r"[^\w\-.,' ()]+", "_", s).strip(" .")[:n] or "_"


def save(im, path):
    Image.fromarray(im).save(path)


def wav(path, sectors):
    with wave.open(path, "wb") as w:
        w.setnchannels(1); w.setsampwidth(2); w.setframerate(RATE)
        w.writeframes(xa_mono(sectors).tobytes())


# ---- text -------------------------------------------------------------------------------------
def page_text(b):
    """A page: u32 id, u16 lines, u32 first line, u16 flag, u16 offsets[lines], then the runs.
    In a run, 0 introduces a code: 7F ends the line, 80+ is an object with its own length,
    anything else selects a type style."""
    n, = struct.unpack_from(">H", b, 4)
    if not n or 12 + 2 * n > len(b):
        return ""
    p, = struct.unpack_from(">H", b, 12)
    if p != 12 + 2 * n:
        return ""
    last, = struct.unpack_from(">H", b, 12 + 2 * (n - 1))
    out = []
    while p < len(b):
        c = b[p]
        if c:
            q = b.find(b"\0", p)
            q = len(b) if q < 0 else q
            out.append(b[p:q].decode("mac_roman"))
            p = q
            continue
        k = b[p + 1] if p + 1 < len(b) else 0
        if k == 0x7F:
            out.append("\n")
            p += 2
            if p > last:
                break
        elif k >= 0x80:
            ln, = struct.unpack_from(">H", b.ljust(p + 4, b"\0"), p + 2)
            if ln < 2:
                break
            if k == 0x80:
                out.append("\n== %s ==\n" % b[p + 8:p + 2 + ln].split(b"\0")[0].decode("mac_roman"))
            elif k == 0x88:
                if ln == 0x5E:  # 10 bytes of layout, then a copy of the picture record
                    code = b[p + 0x4C:p + 0x54].decode("latin1").strip("\0")
                    out.append("[figure %s]" % code)
            p += 2 + ln
        elif k == 0:
            break
        else:
            p += 2
            if k == 3 and b[p:p + 2] == b"s\0":  # symbol font: the entry's section marker
                out.append("* ")
                p += 1
    return "".join(c for c in "".join(out) if c >= " " or c == "\n")


def do_text(job):
    name, a, b, path = job
    f = C[name]
    t = "".join(page_text(C.block(f, i)) for i in range(a, b))
    open(path, "w", encoding="utf-8").write(t)
    return len(t)


def do_index(job):
    name, path = job
    with open(path, "w", encoding="utf-8") as o:
        o.write("sector\tcount\tkey\n")
        for r in Database(C, C[name]):
            o.write("%d\t%d\t%s\n" % (r.sector, r.nsect, r.key))
    return 1


# ---- pictures ---------------------------------------------------------------------------------
def picture(f, at, r):
    """r: the 82-byte picture descriptor, whose first 0x16 bytes are the record links."""
    sector, count = struct.unpack_from(">II", r, 0x16)
    w, h = struct.unpack_from(">HH", r, 0x28)
    clut, data = struct.unpack_from(">HH", r, 0x32)
    kind, y, u, v = r[0x46:0x4A]
    raw = b"".join(C.data(f, at + sector + i) for i in range(count))
    x = raw[data:]
    if kind == 100:
        im = dyuv_rgb(unpack_dyuv(x, w, h), (y, u, v))
    elif kind == 101:
        im = dyuv_rgb(unpack_bw(x, w, h), (y, u, v))
    elif kind == 8:
        im = np.frombuffer(raw[clut + 4:clut + 388], np.uint8).reshape(-1, 3)[rl7(x, w, h)]
    else:
        raise ValueError("picture type %d" % kind)
    text, = struct.unpack_from(">H", r, 0x24)
    return im, page_text(raw[:text or clut]) if text else ""


def do_pictures(job):
    recs, out = job
    f = C["PICTURES"]
    at = Database(C, f).data_at
    caps = []
    for n, r, key in recs:
        # The 8-character art code is truncated on disc and not unique, so number the files.
        code = safe(r[0x3E:0x46].decode("latin1").strip("\0"))
        im, cap = picture(f, at, r)
        name = "%05d_%s.png" % (n, code)
        save(im, os.path.join(out, "figures" if key == "ZZZZZZZZ" else "photos", name))
        caps.append((name, key, " ".join(cap.split())))
    return caps


def do_sound(job):
    r, key, out = job
    f = C["SOUNDS"]
    at = Database(C, f).data_at
    s, n = struct.unpack_from(">II", r, 22)
    idx = [at + s + i for i in range(n)]
    wav(os.path.join(out, safe(key) + ".wav"), [C.data(f, i) for i in idx if C.sub(f, i)[2] & AUDIO])
    im, _ = picture(f, at, r[0x30:])
    save(im, os.path.join(out, safe(key) + ".png"))
    return 1


def do_slides(job):
    name, s, n, key, out = job
    f = C[name]
    at = Database(C, f).data_at + s
    d = os.path.join(out, safe(key))
    os.makedirs(d, exist_ok=True)
    h = C.data(f, at)
    count, = struct.unpack_from(">H", h, 8)
    for i in range(count):
        no, w, ht, sec, _, _, k, _, _, _t = struct.unpack_from(">IHHHHHHHHI", h, 12 + i * 24)
        if not w:
            break
        raw = b"".join(C.data(f, at + sec + j) for j in range(k))
        if len(raw) >= w * ht * 3 // 4:
            save(dyuv_rgb(unpack_dyuv(raw, w, ht)), os.path.join(d, "%03d.png" % (no + 1)))
    aud = [C.data(f, at + i) for i in range(n) if C.sub(f, at + i)[2] & AUDIO]
    if aud:
        wav(os.path.join(d, "narration.wav"), aud)
    return 1


W, H = 136, 90  # forced by CMovie..GotoMovie, whatever the index record says


def do_movie(job):
    name, s, n, key, out = job
    f = C[name]
    at = Database(C, f).data_at + s
    frames, buf, aud, chan = [], [], [], None
    for i in range(at, at + n):
        _, ch, sm, _ = C.sub(f, i)
        if sm & AUDIO:
            aud.append(C.data(f, i))
        elif sm & VIDEO:
            if buf and ch != chan:
                frames.append(b"".join(buf)); buf = []
            chan = ch
            buf.append(C.data(f, i))
    if buf:
        frames.append(b"".join(buf))
    frames = [dyuv_rgb(unpack_dyuv(x, W, H)) for x in frames if len(x) >= W * H * 3 // 4]
    base = os.path.join(out, safe(key))
    wav(base + ".wav", aud)
    if shutil.which("ffmpeg"):
        p = subprocess.Popen(["ffmpeg", "-loglevel", "error", "-y", "-f", "rawvideo", "-pix_fmt", "rgb24",
                              "-s", "%dx%d" % (W, H), "-r", "15", "-i", "-", "-i", base + ".wav",
                              "-pix_fmt", "yuv420p", "-crf", "16", base + ".mp4"], stdin=subprocess.PIPE)
        p.communicate(b"".join(x.tobytes() for x in frames))
        if p.returncode == 0:
            os.unlink(base + ".wav")
    else:
        os.makedirs(base, exist_ok=True)
        for i, x in enumerate(frames):
            save(x, os.path.join(base, "%05d.png" % i))
    return len(frames)


def resources():
    """(segment, type, id, width, height, bytes) from comptonres.rsrc"""
    f = C["comptonres.rsrc"]
    b = b"".join(C.data(f, i) for i in range(f.count))
    n, = struct.unpack_from(">H", b, 4)
    for s in range(n):
        base, k, _size, _ = struct.unpack_from(">IHII", b, 6 + 14 * s)
        for j in range(k):
            t, i, fl, off, size, w, h = struct.unpack_from(">4sHHIIHH", b, base + 24 * j)
            at = off if fl == 1 else base + off  # full-screen art sits outside the loaded segment
            yield s, t.decode().strip(), i, w, h, b[at:at + size]


# Art that needs a palette other than 256: matched by eye against the main menu and title screen.
PALETTE = {(1, 1024): 257, (1, 2000): 258}


def do_resources(out):
    pal, n = {}, 0
    res = list(resources())
    for s, t, i, w, h, b in res:
        if t == "PLTE":
            pal[s, i] = np.frombuffer(b[4:4 + (len(b) - 4) // 3 * 3], np.uint8).reshape(-1, 3)
            pal.setdefault(s, pal[s, i])
    grey = np.repeat(np.arange(256, dtype=np.uint8)[:, None], 3, 1)
    for s, t, i, w, h, b in res:
        d = os.path.join(out, "%02d" % s)
        os.makedirs(d, exist_ok=True)
        path = os.path.join(d, "%s_%d" % (t, i))
        if t == "IFF" and len(b) == w * h:
            p = pal.get((s, PALETTE.get((s, i), 256)), pal.get(s, grey))
            save(p[np.minimum(np.frombuffer(b, np.uint8), len(p) - 1)].reshape(h, w, 3), path + ".png")
        elif t == "IFF" and w * h:
            p = pal.get(s, grey)
            save(p[rl7(b, w, h) % len(p)], path + ".png")
        elif t == "TEXT":
            open(path + ".txt", "w").write(b.split(b"\0")[0].decode("mac_roman"))
        else:
            open(path + ".bin", "wb").write(b)
        n += 1
    return n


def main():
    if len(sys.argv) < 3:
        raise SystemExit(__doc__)
    path, out = sys.argv[1:3]
    what = set(sys.argv[3:]) or set("files text pictures sounds slideshows movies resources atlas".split())
    tmp = None
    if path.lower().endswith(".chd"):
        tmp = tempfile.TemporaryDirectory()
        b = os.path.join(tmp.name, "d.bin")
        subprocess.run(["chdman", "extractcd", "-i", path, "-o", b + ".cue", "-ob", b], check=True,
                       stdout=subprocess.DEVNULL, stderr=subprocess.DEVNULL)
        path = b
    init(path)
    mk = lambda *p: (os.makedirs(os.path.join(out, *p), exist_ok=True), os.path.join(out, *p))[1]
    with Pool(initializer=init, initargs=(path,)) as pool:
        if "files" in what:
            d = mk("files")
            for e in DISC.files():
                if e.path != "COMPTON":
                    open(os.path.join(d, e.path), "wb").write(DISC.read(e))
        if "resources" in what:
            print("resources", do_resources(mk("resources")))
        if "atlas" in what:
            f = C["ATLAS.DAT"]
            print("map lines and labels", atlas.export(b"".join(C.block(f, i) for i in range(f.count)), mk("atlas")))
        jobs = []
        if "text" in what:
            d = mk("text")
            tj = []
            for n in ("ARTICLES", "DICTIONARY", "TIMELINE", "TOPICTREE"):
                db = Database(C, C[n])
                step = 1500
                for k, a in enumerate(range(db.data_at, C[n].count, step)):
                    tj.append((n, a, min(a + step, C[n].count), os.path.join(d, "%s_%02d.txt" % (n, k))))
            jobs.append(("text characters", pool.map_async(do_text, tj, 1), sum))
            ij = [(n, os.path.join(d, n + ".index.tsv")) for n in
                  ("ARTICLES", "DICTIONARY", "TIMELINE", "TOPICTREE", "SEARCH", "ATLAS_LABELS")]
            jobs.append(("indexes", pool.map_async(do_index, ij, 1), len))
        if "movies" in what:
            mj = [(n, r.sector, r.nsect, r.key, mk(n.lower())) for n in ("MOVIES", "ANIMATIONS")
                  for r in Database(C, C[n])]
            jobs.append(("movie frames", pool.map_async(do_movie, mj, 1), sum))
        if "slideshows" in what:
            sj = [(n, r.sector, r.nsect, r.key, mk("slideshows")) for n in ("SLIDESHOWS", "CREDITS")
                  for r in Database(C, C[n])]
            jobs.append(("slideshows", pool.map_async(do_slides, sj, 1), len))
        if "sounds" in what:
            d = mk("sounds")
            jobs.append(("sounds", pool.map_async(do_sound, [(r.raw, r.key, d) for r in
                        Database(C, C["SOUNDS"])], 4), len))
        if "pictures" in what:
            d = mk("pictures")
            mk("pictures", "photos"); mk("pictures", "figures")
            recs = [(i, r.raw, r.key) for i, r in enumerate(Database(C, C["PICTURES"]))]
            pj = pool.map_async(do_pictures, [(recs[i:i + 40], d) for i in range(0, len(recs), 40)], 1)
            caps = [c for part in pj.get() for c in part]
            with open(os.path.join(d, "captions.tsv"), "w", encoding="utf-8") as o:
                o.writelines("\t".join(c) + "\n" for c in caps)
            print("pictures", len(caps))
        for name, r, f in jobs:
            print(name, f(r.get()))


if __name__ == "__main__":
    main()
