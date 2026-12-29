// The CD-i video chip: display control programs, two picture planes, mattes and the pointer.
#include <stdlib.h>
#include "core.h"

#define TABLES 24
typedef struct { int kind, lines; u32 *op; } Table;      // kind 0 free, 1 field table, 2 line table
static Table tab[TABLES];
static struct { int fct, line, lct, start; } link_[8];
static int links, shown[2];
static bool fresh;

int cursor_x, cursor_y;
static bool cursor_on;
static u32 cursor_col;
static u16 cursor_pat[16];
static int hit_x, hit_y;

typedef struct { u32 vsr, start, key; u8 method, trans, weight; bool runs; } Plane;
static struct { Plane p[2]; u32 clut[256], clut_sum; int bank; bool b_front, mix; u32 backdrop; u32 region[8]; } v;

static u16 to565[3][256];                                // black is 16, white is 235
static s16 rv[256], gu[256], gv[256], bu[256];
static const u8 delta[16] = {0, 1, 4, 9, 16, 27, 44, 79, 128, 177, 212, 229, 240, 247, 252, 255};

void video_reset(void) {
    for (int i = 0; i < TABLES; i++) free(tab[i].op);
    memset(tab, 0, sizeof tab);
    memset(&v, 0, sizeof v);
    fresh = false; links = 0; shown[0] = shown[1] = 0; cursor_on = false;
    v.p[0].weight = v.p[1].weight = 63;
    for (int i = 0; i < 256; i++) {
        int c = (i - 16) * 255 / 219;
        c = c < 0 ? 0 : c > 255 ? 255 : c;
        to565[0][i] = c >> 3 << 11; to565[1][i] = c >> 2 << 5; to565[2][i] = c >> 3;
        rv[i] = 1.371 * (i - 128); gu[i] = 0.337 * (i - 128); gv[i] = 0.698 * (i - 128); bu[i] = 1.733 * (i - 128);
    }
}

static int create(int kind, int lines) {
    for (int i = 1; i < TABLES; i++)
        if (!tab[i].kind) {
            int n = kind == 1 ? lines : lines * 8;
            if (!(tab[i].op = malloc(n * 4 + 4))) return 0;
            for (int k = 0; k < n; k++) tab[i].op[k] = 0x10000000;
            tab[i].kind = kind; tab[i].lines = lines;
            return i;
        }
    return 0;
}
static Table *table(u32 id, int kind) { return id && id < TABLES && tab[id].kind == kind ? &tab[id] : NULL; }

int dc_call(int fn, u32 *d, u32 a0) {
    Table *t;
    switch (fn) {
    case 0: case 6: d[0] = create(fn ? 2 : 1, d[4]); return d[0] ? 0 : 0xCF;
    case 2:
        if (!(t = table(d[3], 1))) return 0xC9;
        for (u32 i = 0; i < d[5]; i++) if (d[4] + i < (u32)t->lines) t->op[d[4] + i] = rd32(a0 + i * 4);
        return 0;
    case 4:
        if (!(t = table(d[3], 1))) return 0xC9;
        if (d[4] < (u32)t->lines) t->op[d[4]] = d[5];
        return 0;
    case 5: case 11:
        if ((t = table(d[3], fn == 5 ? 1 : 2))) { free(t->op); memset(t, 0, sizeof *t); }
        return 0;
    case 8: case 28:                                     // table, line, column, lines, columns
        if (!(t = table(d[3], 2))) return 0xC9;
        for (u32 y = 0; y < d[6]; y++, a0 += d[7] * 4)
            for (u32 x = 0; x < d[7]; x++)
                if (d[4] + y < (u32)t->lines && d[5] + x < 8) t->op[(d[4] + y) * 8 + d[5] + x] = rd32(a0 + x * 4);
        return 0;
    case 16:
        if (!(t = table(d[3], 2))) return 0xC9;
        for (u32 y = 0; y < d[6]; y++)
            for (u32 x = 0; x < d[7]; x++)
                if (d[4] + y < (u32)t->lines && d[5] + x < 8) t->op[(d[4] + y) * 8 + d[5] + x] = 0x10000000;
        return 0;
    case 12:
        for (int i = 0; i <= links; i++)
            if (i == links || link_[i].fct == (int)d[3]) {
                if (i == links) { if (links == 8) return 0xCF; links++; }
                link_[i].fct = d[3]; link_[i].lct = d[4]; link_[i].start = d[5];
                break;
            }
        return 0;
    case 14: shown[0] = d[3]; shown[1] = d[4]; return 0;
    case 15: case 19: return 0;                          // interlace and compatibility: nothing to do
    }
    return 0xD0;
}

void gc_call(int fn, u32 *d, u32 a0) {
    switch (fn) {
    case 0: cursor_x = (d[3] >> 16) / 2; cursor_y = (d[3] & 0xFFFF) / 2; break;
    case 1: cursor_on = true; break;
    case 2: cursor_on = false; break;
    case 3:
        hit_x = (s16)(d[3] >> 16); hit_y = (s16)d[3];
        for (int i = 0; i < 16; i++) cursor_pat[i] = rd16(a0 + i * 2);
        break;
    case 4: cursor_col = d[3]; break;
    }
}

static void run(u32 op, int plane) {
    Plane *p = &v.p[plane];
    u32 c = op >> 24;
    if (c >= 0x40 && c < 0x60) { p->vsr = op & 0xFFFFFF; return; }
    if (c == 0x78) { p->runs = (op & 3) == 2; return; }
    if (c >= 0x80 && c < 0xC0) {
        u32 i = (v.bank * 64 + (c & 63)) & 255, rgb = op & 0xFFFFFF;
        v.clut_sum += (rgb - v.clut[i]) * (2 * i * i * 40503u + 2654435761u);   // depends only on the palette's contents
        v.clut[i] = rgb;
        return;
    }
    switch (c) {
    case 0xC0: v.p[0].method = op & 15; v.p[1].method = op >> 8 & 15; break;
    case 0xC1: v.p[0].trans = op & 15; v.p[1].trans = op >> 8 & 15; v.mix = !(op & 0x800000); break;
    case 0xC2: v.b_front = op & 1; break;
    case 0xC3: v.bank = op & 3; break;
    case 0xC4: v.p[0].key = op & 0xFCFCFC; break;
    case 0xC6: v.p[1].key = op & 0xFCFCFC; break;
    case 0xCA: v.p[0].start = op & 0xFFFFFF; break;
    case 0xCB: v.p[1].start = op & 0xFFFFFF; break;
    case 0xD8: v.backdrop = op & 15; break;
    case 0xDB: v.p[0].weight = op & 63; break;
    case 0xDC: v.p[1].weight = op & 63; break;
    default: if (c >= 0xD0 && c < 0xD8) v.region[c & 7] = op;
    }
}

static inline int clamp(int c) { return c < 0 ? 0 : c > 255 ? 255 : c; }

// One line of a plane as 24-bit colours. The top byte is 1 where the plane is see-through.
static bool plane_line(int k, u32 *out) {
    Plane *p = &v.p[k];
    int tc = p->trans, m = p->method;
    if (!m || (tc & 15) == 0) {
        if (m == 1 || m == 3 || m == 5) if (!p->runs) p->vsr += SCR_W;
        return false;
    }
    bool keyed = tc == 1 || tc == 5 || tc == 6, inv = tc == 9 || tc == 13 || tc == 14;
    if (m == 5) {
        const u8 *s = ram + bus(p->vsr);
        int y = p->start >> 16 & 255, u = p->start >> 8 & 255, w = p->start & 255;
        for (int x = 0; x < SCR_W; x += 2, s += 2) {
            y += delta[s[0] & 15]; u += delta[s[0] >> 4]; w += delta[s[1] >> 4];
            int r = rv[w & 255], g = gu[u & 255] + gv[w & 255], b = bu[u & 255], a = y & 255;
            out[x] = clamp(a + r) << 16 | clamp(a - g) << 8 | clamp(a + b);
            y += delta[s[1] & 15]; a = y & 255;
            out[x + 1] = clamp(a + r) << 16 | clamp(a - g) << 8 | clamp(a + b);
        }
        p->vsr += SCR_W;
        return true;
    }
    if (m != 1 && m != 3) return false;
    const u32 *clut = v.clut + (k ? 128 : 0);
    int mask = m == 1 && !k ? 255 : 127;
    u32 pal[256];
    for (int i = 0; i <= mask; i++) {
        bool same = (clut[i] & 0xFCFCFC) == p->key;
        pal[i] = clut[i] | (((keyed && same) || (inv && !same)) ? 1u << 24 : 0);
    }
    if (!p->runs) {
        const u8 *s = ram + bus(p->vsr);
        for (int x = 0; x < SCR_W; x++) out[x] = pal[s[x] & mask];
        p->vsr += SCR_W;
        return true;
    }
    u32 a = p->vsr;
    for (int x = 0; ; ) {                                // a zero length fills the line and ends it
        int c = rd8(a++), n = 1;
        if (c & 128) { n = rd8(a++); if (!n) { while (x < SCR_W) out[x++] = pal[c & 127]; break; } }
        while (n-- && x < SCR_W) out[x++] = pal[c & 127];
        if (x >= SCR_W && !(c & 128 && !n)) {            // full line: the end marker may still follow
            if (rd8(a) & 128 && !rd8(a + 1)) a += 2;
            break;
        }
    }
    p->vsr = a;
    return true;
}

static inline u32 blend(u32 a, int wa, u32 b, int wb) {
    u32 out = 0;
    for (int s = 16; s >= 0; s -= 8) {
        int c = (((int)(a >> s & 255) - 16) * wa >> 6) + (((int)(b >> s & 255) - 16) * wb >> 6) + 16;
        out |= clamp(c) << s;
    }
    return out;
}

// A line is only worked out again when its data or settings differ from last time.
typedef struct { Plane p[2]; u32 clut_sum, region[8]; int bank; bool b_front, mix, shown[2]; } State;
static State was[SCR_H];
static u8 copy[2][SCR_H][SCR_W];
static u16 base[SCR_H][SCR_W];

static bool same_line(int y, const bool *use) {
    static State s;                                      // static, so padding is always zero
    bool same = fresh, clut = false;
    for (int k = 0; k < 2; k++) {
        const Plane *p = &v.p[k];
        s.p[k].start = p->start; s.p[k].key = p->key; s.p[k].method = p->method; s.p[k].trans = p->trans;
        s.p[k].weight = p->weight; s.p[k].runs = p->runs; s.p[k].vsr = 0; s.shown[k] = use[k];
        if (!use[k]) continue;
        if (p->method != 5) clut = true;
        if (p->runs && p->method != 5) { same = false; continue; }
        const u8 *src = ram + bus(p->vsr);
        if (memcmp(copy[k][y], src, SCR_W)) { memcpy(copy[k][y], src, SCR_W); same = false; }
    }
    s.clut_sum = clut ? v.clut_sum : 0; memcpy(s.region, v.region, sizeof s.region);
    s.b_front = v.b_front; s.mix = v.mix;
    if (memcmp(&s, &was[y], sizeof s)) { was[y] = s; same = false; }
    return same;
}

static void draw_line(int y) {
    static u32 line[2][SCR_W + 2];
    u16 *out = base[y];
    bool on[2] = {shown[0] && plane_line(0, line[0]), shown[1] && plane_line(1, line[1])};
    int w[2] = {v.p[0].weight, v.p[1].weight}, nr = 0;
    for (int k = 0; k < 2; k++) w[k] += w[k] == 63;      // 63 means all of it
    for (int x = 0; x < SCR_W; ) {
        while (nr < 8 && (v.region[nr] >> 20 & 15) && (v.region[nr] & 0x3FF) / 2 <= (u32)x) {
            u32 r = v.region[nr++], o = r >> 20 & 15, wt = r >> 10 & 63;
            wt += wt == 63;
            if (o == 4 || o == 12 || o == 13) w[0] = wt;
            if (o == 6 || o == 14 || o == 15) w[1] = wt;
        }
        int end = SCR_W;                                 // up to here nothing changes
        if (nr < 8 && (v.region[nr] >> 20 & 15) && (int)((v.region[nr] & 0x3FF) / 2) < end) end = (v.region[nr] & 0x3FF) / 2;
        if (end <= x) end = x + 1;
        for (; x < end; x++) {
            bool a = on[0] && !(line[0][x] >> 24), b = on[1] && !(line[1][x] >> 24);
            u32 c;
            if (a && b && v.mix) c = blend(line[0][x], w[0], line[1][x], w[1]);
            else if (a || b) {
                int k = a && b ? v.b_front : b;
                c = line[k][x];
                if (w[k] != 64) c = blend(c, w[k], 0x101010, 0);
            } else c = 0x101010;
            out[x] = to565[0][c >> 16 & 255] | to565[1][c >> 8 & 255] | to565[2][c & 255];
        }
    }
}

int video_render(u16 *out, u8 *dirty) {
    static int old_y = -99, old_x, old_look;
    Table *lct[2] = {0, 0};
    int changed = 0;
    for (int k = 0; k < 2; k++) {
        Table *f = table(shown[k], 1);
        if (!f) continue;
        for (int i = 0; i < f->lines; i++) run(f->op[i], k);
        for (int i = 0; i < links; i++) if (link_[i].fct == shown[k]) lct[k] = table(link_[i].lct, 2);
    }
    for (int y = 0; y < SCR_H; y++) {
        bool use[2];
        for (int k = 0; k < 2; k++) {
            if (lct[k] && y + 1 < lct[k]->lines)         // the program counts lines from 1
                for (int i = 0; i < 8; i++) run(lct[k]->op[(y + 1) * 8 + i], k);
            int m = v.p[k].method;
            use[k] = shown[k] && v.p[k].trans && (m == 1 || m == 3 || m == 5);
        }
        dirty[y] = !same_line(y, use);
        if (dirty[y]) draw_line(y);
        else for (int k = 0; k < 2; k++) if (shown[k] && v.p[k].method && (v.p[k].method == 5 || !v.p[k].runs)) v.p[k].vsr += SCR_W;
    }
    fresh = true;
    int top = cursor_on ? cursor_y - hit_y : -99, look = cursor_col ^ cursor_pat[4] << 8;
    bool moved = top != old_y || cursor_x != old_x || look != old_look;
    for (int y = 0; y < SCR_H; y++) {
        bool here = y >= top && y < top + 16;
        if (moved && (here || (y >= old_y && y < old_y + 16))) dirty[y] = 1;
        if (!dirty[y]) continue;
        changed++;
        memcpy(out + y * SCR_W, base[y], SCR_W * 2);
        if (!here || !cursor_on) continue;
        u16 col = (cursor_col & 4 ? 0xF800 : 0) | (cursor_col & 2 ? 0x07E0 : 0) | (cursor_col & 1 ? 0x001F : 0);
        for (int i = 0; i < 16; i++) {
            int x = cursor_x - hit_x + i;
            if (cursor_pat[y - top] >> (15 - i) & 1 && x >= 0 && x < SCR_W) out[y * SCR_W + x] = col;
        }
    }
    old_y = top; old_x = cursor_x; old_look = look;
    return changed;
}

#ifdef VIDEO_DEBUG
#include <stdio.h>
void video_dump(void) {
    for (int k = 0; k < 2; k++) {
        Table *f = table(shown[k], 1);
        printf("plane %d fct %d:", k, shown[k]);
        for (int i = 0; f && i < f->lines; i++) if (f->op[i] >> 28 != 1 && f->op[i] >> 30 != 2) printf(" %08x", f->op[i]);
        puts("");
        u32 last[8] = {0};
        for (int i = 0; i < links; i++) if (link_[i].fct == shown[k]) {
            Table *t = table(link_[i].lct, 2);
            printf(" lct %d at %d, %d lines\n", link_[i].lct, link_[i].start, t ? t->lines : 0);
            for (int y = 0; t && y < t->lines && y < 260; y++) {
                bool same = true;
                for (int x = 0; x < 8; x++) if (t->op[y * 8 + x] != last[x]) same = false;
                if (same) continue;
                printf("  %3d", y);
                for (int x = 0; x < 8; x++) { last[x] = t->op[y * 8 + x]; if (last[x] >> 28 != 1) printf(" %d:%08x", x, last[x]); }
                puts("");
            }
        }
    }
}
#endif
