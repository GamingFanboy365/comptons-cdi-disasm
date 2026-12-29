#!/usr/bin/env python3
"""Bring-your-own-ROM asset extractor for Compton's Interactive Encyclopedia (CD-i, 1995).

    extract.py DISC OUTDIR [what ...]

DISC is your own dump: a raw .bin, or a .chd if MAME's chdman is installed.
what: files text pictures sounds slideshows movies resources atlas
      timemachine icons help   (default: all)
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
from cdidisc import AUDIO, EOR, TRIGGER, VIDEO, Disc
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


KINDS = ("ARTICLES", "PICTURES", "SLIDESHOWS", "ANIMATIONS", "MOVIES", "SOUNDS")  # result types 0 to 5


def do_search(job):
    """The word index: which records hold each word, and where in the text it stands."""
    out, first, last = job
    f = C["SEARCH"]
    db = Database(C, f)
    titles = [{(r.page, r.slot): r.key for r in Database(C, C[k])} for k in KINDS]
    n = 0
    with open(out, "w", encoding="utf-8") as o:
        if first == db.first:
            o.write("word\tkind\ttitle\tline\tcolumn\n")
        for r in db.scan(first, last):
            page, slot, left = r.sector, r.raw[0x20], sum(struct.unpack_from(">6H", r.raw, 0x22))
            b = C.block(f, db.data_at + page)
            while left:
                if slot >= struct.unpack_from(">H", b)[0]:
                    page, slot = page + 1, 0
                    b = C.block(f, db.data_at + page)
                p, s, kind, line, col = struct.unpack_from(">HBBHH", b, 2 + slot * 8)
                o.write("%s\t%s\t%s\t%d\t%d\n" % (r.key, KINDS[kind].lower(), titles[kind][p, s], line, col))
                slot, left, n = slot + 1, left - 1, n + 1
    return n


def do_labels(out):
    n = 0
    with open(out, "w", encoding="utf-8") as o:
        o.write("name\tid\tlongitude\tlatitude\tzoom\n")
        for r in Database(C, C["ATLAS_LABELS"]):
            num, lon, lat, zoom = struct.unpack_from(">IiiI", r.raw, 0x20)
            o.write("%s\t%d\t%.2f\t%.2f\t%d\n" % (r.key, num, lon / 100, lat / 100, zoom))
            n += 1
    return n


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


def encode(base, frames, rate):
    """RGB frames, with base.wav if there is one, to base.mp4; without ffmpeg, to a folder of PNGs."""
    if not shutil.which("ffmpeg"):
        os.makedirs(base, exist_ok=True)
        for i, x in enumerate(frames):
            save(x, os.path.join(base, "%05d.png" % i))
        return
    h, w = frames[0].shape[:2]
    if h % 2 or w % 2:  # yuv420p needs even sizes
        frames = [np.pad(x, ((0, h % 2), (0, w % 2), (0, 0)), "edge") for x in frames]
        h, w = frames[0].shape[:2]
    sound = ["-i", base + ".wav"] if os.path.exists(base + ".wav") else []
    p = subprocess.Popen(["ffmpeg", "-loglevel", "error", "-y", "-f", "rawvideo", "-pix_fmt", "rgb24",
                          "-s", "%dx%d" % (w, h), "-r", str(rate), "-i", "-"] + sound +
                         ["-pix_fmt", "yuv420p", "-crf", "16", base + ".mp4"], stdin=subprocess.PIPE)
    p.communicate(b"".join(x.tobytes() for x in frames))
    if p.returncode == 0 and sound:
        os.unlink(base + ".wav")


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
    encode(base, frames, 15)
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


def resource(seg, kind, num):
    return next(b for s, t, i, _, _, b in resources() if (s, t, i) == (seg, kind, num))


def palette(seg, num):
    b = resource(seg, "PLTE", num)
    return np.frombuffer(b[4:4 + (len(b) - 4) // 3 * 3], np.uint8).reshape(-1, 3)


def do_travel(job):
    """Time machine: five sectors a frame, whose video sectors hold u16 frame number, u8 count of click boxes,
    u8 time period, up to three boxes from 6, and from 30 a 384x112 RL7 picture (CTimeMachTravel..LinkFrame)."""
    name, out = job
    f, pal = C[name], palette(9, 257)
    frames, aud = [], []
    for i in range(0, f.count, 5):
        x = b""
        for j in range(i, min(i + 5, f.count)):
            sm = C.sub(f, j)[2]
            if sm & AUDIO:
                aud.append(C.data(f, j))
            elif sm & VIDEO:
                x += C.data(f, j)
        if x:
            frames.append(pal[np.minimum(rl7(x[30:], 384, 112), len(pal) - 1)])
    base = os.path.join(out, name.split(".")[0])
    wav(base + ".wav", aud)
    encode(base, frames, 15)
    return len(frames)


def do_icon(job):
    """A main menu icon: BIN 256 gives u32 first sector, u16 width, height, u32 frame size (raw pixels)."""
    n, out = job
    f, pal = C["DISCANIMATIONS.RTR"], palette(1, 257)
    at, w, h, size = struct.unpack_from(">IHHI", resource(1, "BIN", 256), 12 * n)
    frames, aud, buf = [], [], b""
    for i in range(at, f.count):
        sm = C.sub(f, i)[2]
        if sm & AUDIO:
            aud.append(C.data(f, i))
        elif sm & VIDEO:
            buf += C.data(f, i)
            if sm & TRIGGER:  # last sector of the frame
                frames.append(pal[np.minimum(np.frombuffer(buf[:w * h], np.uint8), len(pal) - 1)].reshape(h, w, 3))
                buf = b""
        if sm & EOR:
            break
    base = os.path.join(out, "menu_icon_%d" % n)
    wav(base + ".wav", aud)
    encode(base, frames, 12.5)
    return len(frames)


def do_help(job):
    """Spoken help: BIN 2 in segment 0 lists (number, first sector, channel); each runs to its end-of-record."""
    num, i, ch, out = job
    f, aud = C["HELP"], []
    while i < f.count:
        _, c, sm, _ = C.sub(f, i)
        if c == ch and sm & AUDIO:
            aud.append(C.data(f, i))
            if sm & EOR:
                break
        i += 1
    wav(os.path.join(out, "help_%04d.wav" % num), aud)
    return 1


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
    what = set(sys.argv[3:]) or set("files text pictures sounds slideshows movies resources atlas timemachine icons help".split())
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
                  ("ARTICLES", "DICTIONARY", "TIMELINE", "TOPICTREE")]
            jobs.append(("indexes", pool.map_async(do_index, ij, 1), len))
            db = Database(C, C["SEARCH"])
            jobs.append(("search entries", pool.map_async(do_search, [(os.path.join(d, "SEARCH_%02d.tsv" % k), a,
                        min(a + 399, db.last)) for k, a in enumerate(range(db.first, db.last + 1, 400))], 1), sum))
            jobs.append(("map gazetteer", pool.map_async(do_labels, [os.path.join(d, "ATLAS_LABELS.tsv")]), sum))
        if "movies" in what:
            mj = [(n, r.sector, r.nsect, r.key, mk(n.lower())) for n in ("MOVIES", "ANIMATIONS")
                  for r in Database(C, C[n])]
            jobs.append(("movie frames", pool.map_async(do_movie, mj, 1), sum))
        if "timemachine" in what:
            d = mk("timemachine")
            jobs.append(("time machine frames", pool.map_async(do_travel, [(x.name, d) for x in C.files
                        if "TimeMach" in x.name], 1), sum))
        if "icons" in what:
            jobs.append(("menu icon frames", pool.map_async(do_icon, [(n, mk("icons")) for n in range(6)], 1), sum))
        if "help" in what:
            d, t = mk("help"), resource(0, "BIN", 2)
            hj = [struct.unpack_from(">3H", t, p) + (d,) for p in range(0, len(t) - 5, 6)]
            jobs.append(("help messages", pool.map_async(do_help, hj, 4), len))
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
