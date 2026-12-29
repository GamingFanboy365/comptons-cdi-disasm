"""Decoders for the disc's media, each following the routine named in its docstring."""
import numpy as np

DELTA = np.array([0, 1, 4, 9, 16, 27, 44, 79, 128, 177, 212, 229, 240, 247, 252, 255])


def unpack_dyuv(src, w, h):
    """DeCompressDyuv: line pairs; the 2nd line stores only luma nibbles and reuses line 1's chroma."""
    out = np.zeros((h & ~1, w), np.uint8)
    s = np.frombuffer(src, np.uint8)
    half = w // 2
    p = 0
    for y in range(0, h & ~1, 2):
        a = s[p:p + w]
        b = s[p + w:p + w + half].reshape(-1, 4)
        if len(a) < w or b.size < half:
            break
        out[y] = a
        low = np.empty(w, np.uint8).reshape(-1, 8)
        low[:, :4], low[:, 4:] = b & 15, b >> 4
        out[y + 1] = (a & 0xF0) | low.reshape(-1)
        p += w + half
    return out


def unpack_bw(src, w, h):
    """DeCompressBWToDyuv: luma nibbles only; low nibbles are line 1, high nibbles line 2."""
    h &= ~1
    s = np.frombuffer(src[:w * h // 2].ljust(w * h // 2, b"\0"), np.uint8).reshape(h // 2, w)
    out = np.empty((h, w), np.uint8)
    out[0::2], out[1::2] = s & 15, s >> 4
    return out


def dyuv_rgb(b, start=(128, 128, 128)):
    """CD-i DYUV: byte pairs (dU:dY)(dV:dY), 16-level delta, each line restarting from `start` YUV."""
    dy = DELTA[b & 15]
    y = (start[0] + np.cumsum(dy, 1)) & 255
    u = (start[1] + np.cumsum(DELTA[b[:, 0::2] >> 4], 1)) & 255
    v = (start[2] + np.cumsum(DELTA[b[:, 1::2] >> 4], 1)) & 255
    u, v = (np.repeat(x, 2, 1).astype(float) - 128 for x in (u, v))
    y = y.astype(float)
    rgb = np.stack([y + 1.371 * v, y - 0.337 * u - 0.698 * v, y + 1.733 * u], -1)
    return np.clip(rgb + 0.5, 0, 255).astype(np.uint8)


def rl7(src, w, h):
    """CD-i RL7: 0ccccccc = one pixel; 1ccccccc nn = run of nn, nn 0 = to end of line."""
    out = np.zeros((h, w), np.uint8)
    p, n = 0, len(src)
    for y in range(h):
        x = 0
        while p < n:
            c = src[p]
            p += 1
            if c < 128:
                k = 1
            else:
                c &= 127
                k = src[p] if p < n else 0
                p += 1
                if k == 0:
                    out[y, x:] = c
                    break
            out[y, x:x + k] = c
            x += k
    return out


def xa_mono(sectors):
    """CD-i level B/C mono ADPCM: 18 sound groups of 128 bytes per sector -> 16-bit samples."""
    k0 = (0.0, 0.9375, 1.796875, 1.53125)
    k1 = (0.0, 0.0, -0.8125, -0.859375)
    out, a, b = [], 0.0, 0.0
    for s in sectors:
        g = np.frombuffer(s[:2304], np.uint8).reshape(18, 128)
        n = g[:, 16:].reshape(18, 28, 4)
        units = np.empty((18, 8, 28), int)
        units[:, 0::2] = (n & 15).transpose(0, 2, 1)
        units[:, 1::2] = (n >> 4).transpose(0, 2, 1)
        units = np.where(units > 7, units - 16, units)
        par = g[:, [4, 5, 6, 7, 12, 13, 14, 15]]
        for i in range(18):
            for u in range(8):
                r, f = int(par[i, u]) & 15, int(par[i, u]) >> 4 & 3
                f0, f1, m = k0[f], k1[f], float(1 << max(12 - r, 0))
                for d in units[i, u].tolist():
                    a, b = d * m + a * f0 + b * f1, a
                    out.append(a)
    return np.clip(np.array(out), -32768, 32767).astype("<i2")
