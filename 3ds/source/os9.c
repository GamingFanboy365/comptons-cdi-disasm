// A stand-in for CD-RTOS: enough of its files, memory, signals, disc plays and drivers to run cdi_cmebcase.
#include <stdio.h>
#include <stdlib.h>
#include "core.h"

enum { E_PNNF = 0xD8, E_BPNUM = 0xC9, E_UNKSVC = 0xD0, E_EOF = 0xD3, E_NORAM = 0xCF, E_MNF = 0xDD };
enum { GLOB = 0x500, MODULE = 0x1000 };                  // system globals, the program

// Known addresses in the one program this runs, from its own symbol file. Checked against the module's CRC.
#define PROGRAM_CRC 0x782FAF
enum { AT_GETTICKS = 0x2C804, AT_PLAYHELP = 0xDDA4, AT_BLOCKMOVE = 0x2C836 };
enum { G_CONTROLS = -0x301C };

const char *save_path = "bookmarks.dat";
bool os9_exited, os9_idle;
char os9_message[256];
int os9_help = -1;
u32 os9_executed;

static u32 heap, a5world;
static u32 icpt_pc, icpt_a6, sig_queue[32];
static int sig_n;
static Cpu saved;
static bool in_signal;
static enum { RUN, SLEEP, SLEEP_FOREVER } state;
static u32 wake, us_left;

enum { P_NONE, P_CSD, P_DISC, P_SAVE, P_VIDEO, P_AUDIO };
static struct { int kind; u32 pos, lba, size; } path[16];
static u8 save[4096];
static u32 save_size;
static bool save_known;
static const char csd[] = "1:/cd:\r2:/ap:\r3:/vid:LI=525:TV:\r4:/nvr:\r";

static struct { bool on; u32 pcb, lba, us; int path; } play;

static struct { u32 type, tick; s16 x, y; u8 button; } ev[32];
static int ev_in, ev_out, ptr_x = 192, ptr_y = 120, ptr_buttons, held = -1;
static s16 rect[4] = {0, 0, 384, 280};

static void idle(void) { os9_idle = true; cpu.stop = true; }
static u32 ticks(void) { return rd32(GLOB + 0x54); }

u32 os9_malloc(u32 n) {
    u32 a = heap;
    n = (n + 15) & ~15u;
    if (a + n > RAM_SIZE - 16) return 0;
    heap += n;
    memset(ram + a, 0, n);
    return a;
}

void os9_signal(u32 s) { if (sig_n < 32) sig_queue[sig_n++] = s; }

// ---- files ----
static void load_save(void) {
    if (save_known) return;
    save_known = true;
    FILE *f = fopen(save_path, "rb");
    if (f) { save_size = fread(save, 1, sizeof save, f); fclose(f); }
}
static void store_save(void) {
    FILE *f = fopen(save_path, "wb");
    if (f) { fwrite(save, 1, save_size, f); fclose(f); }
}

static int open_path(const char *n, bool create) {
    int i = 3;
    while (i < 16 && path[i].kind) i++;
    if (i == 16) return -E_BPNUM;
    path[i].pos = 0;
    if (!strcmp(n, "/nvr/csd")) { path[i].kind = P_CSD; path[i].size = sizeof csd - 1; }
    else if (!strncmp(n, "/nvr", 4)) {
        load_save();
        if (!save_size && !create) return -E_PNNF;
        if (create) save_size = 0;
        path[i].kind = P_SAVE;
    }
    else if (!strncmp(n, "/vid", 4)) path[i].kind = P_VIDEO;
    else if (!strncmp(n, "/ap", 3)) path[i].kind = P_AUDIO;
    else {
        const char *s = strrchr(n, '/');
        if (!disc_find(s ? s + 1 : n, &path[i].lba, &path[i].size)) return -E_PNNF;
        path[i].kind = P_DISC;
    }
    return i;
}

static int read_path(int p, u32 to, u32 n, bool line) {
    u32 done = 0, pos = path[p].pos, size = path[p].kind == P_SAVE ? save_size : path[p].size;
    if (path[p].kind != P_CSD && path[p].kind != P_SAVE && path[p].kind != P_DISC) return -E_UNKSVC;
    if (pos >= size) return -E_EOF;
    while (done < n && pos < size) {
        u8 c;
        if (path[p].kind == P_DISC) {
            const u8 *s = disc_sector(path[p].lba + pos / 2048);
            if (!s) return -0xF4;
            c = s[4 + pos % 2048];
        } else c = path[p].kind == P_CSD ? (u8)csd[pos] : save[pos];
        wr8(to + done++, c); pos++;
        if (line && c == '\r') break;
    }
    path[p].pos = pos;
    return done;
}

// ---- disc plays ----
// Control block: 0 status, 2 signal, 4 records left, 8 channels, 12 channels straight to sound, 14 lists for video, sound, data.
// List entry: 0 control, 4 signal, 6 next, 10 buffer, 14 size in sectors, 24 bytes so far.
static void play_event(u32 bits) {
    wr16(play.pcb, bits);
    if (rd16(play.pcb + 2)) os9_signal(rd16(play.pcb + 2));
}
static void play_end(u32 bits) { play.on = false; os9_help = -1; play_event(bits | 0x100); }

// The one on-screen text about buttons names the ones on this console. Both are 29 letters, so nothing moves.
static void fix_text(u32 from, u32 to) {
    static const char old[] = "Press any button to continue.", new[] = "Tap or press A/B to continue.";
    _Static_assert(sizeof old == sizeof new, "the text must keep its length");
    if (to > RAM_SIZE) to = RAM_SIZE;
    for (u8 *p = ram + from, *end = ram + to; p + sizeof old - 1 <= end && (p = memchr(p, 'P', end - p)); p++)
        if (p + sizeof old - 1 <= end && !memcmp(p, old, sizeof old - 1)) memcpy(p, new, sizeof new - 1);
}

static bool play_sector(void) {
    if (!rd32(play.pcb + 4)) { sound_cd_stop(); play_end(0); return false; }
    const u8 *s = disc_sector(play.lba++);
    if (!s) { play_end(0x8000); return false; }
    int ch = s[1], sub = s[2];
    if (rd32(play.pcb + 8) >> (ch & 31) & 1) {
        if (sub & SUB_AUDIO && rd16(play.pcb + 12) >> (ch & 15) & 1) sound_cd_sector(s + 4, s[3]);
        else if (sub & (SUB_VIDEO | SUB_AUDIO | SUB_DATA)) {
            u32 lists = rd32(play.pcb + (sub & SUB_VIDEO ? 14 : sub & SUB_AUDIO ? 18 : 22)), slot = lists + (ch & 31) * 4;
            u32 l = lists ? rd32(slot) : 0;
            if (l) {
                u32 n = sub & SUB_AUDIO ? 2304 : sub & SUB_FORM2 ? 2324 : 2048, at = rd32(l + 24), buf = rd32(l + 10);
                if (buf && at + n <= rd32(l + 14) * n) {
                    memcpy(ram + bus(buf + at), s + 4, bus(buf + at) + n < RAM_SIZE ? n : 0);
                    fix_text(buf + (at > 32 ? at - 32 : 0), buf + at + n);
                    wr32(l + 24, at + n);
                    if (at + n == rd32(l + 14) * n) {
                        wr8(l, rd8(l) | 0x80);
                        if (rd32(l + 6)) wr32(slot, rd32(l + 6));
                        if (rd16(l + 4)) os9_signal(rd16(l + 4));
                    }
                }
            }
        }
        u32 bits = sub & (SUB_EOR | SUB_TRIGGER);
        if (sub & SUB_EOR) {
            u32 left = rd32(play.pcb + 4) - 1;
            wr32(play.pcb + 4, left);
            if (!left) { play_end(bits); return false; }
        }
        if (bits) play_event(bits);
    }
    return true;
}

static int start_play(int p, u32 pcb) {
    if (path[p].kind != P_DISC) return E_BPNUM;
    sound_cd_stop();
    play.on = true; play.pcb = pcb; play.path = p; play.us = 0;
    play.lba = path[p].lba + path[p].pos / 2048;
    wr16(pcb, 0);
    if (rd16(pcb + 2) || rd16(pcb + 12)) return 0;
    // Nobody waits for a signal and no sound is due: a plain load. Do it at once.
    for (int n = 0; play.on && n < 4096; n++) {
        u32 total = 0, want = 0;
        for (int k = 14; k <= 22; k += 4) {
            u32 lists = rd32(pcb + k), mask = rd32(pcb + 8), l;
            for (int c = 0; lists && c < 32; c++)
                if (mask >> c & 1 && (l = rd32(lists + c * 4))) { total |= rd8(l) & 0x80; want |= rd32(l + 14); }
        }
        if (total || !want) { play_end(0); break; }
        play_sector();
    }
    return 0;
}

// ---- pointer ----
static void post(u32 type, int button) {
    int next = (ev_in + 1) % 32;
    if (next == ev_out) return;
    ev[ev_in].type = type; ev[ev_in].button = button; ev[ev_in].x = ptr_x; ev[ev_in].y = ptr_y; ev[ev_in].tick = ticks();
    ev_in = next;
}

static void pointer(const Pad *p) {
    int x = p->x, y = p->y, b = p->buttons & 3;
    x = x < rect[0] ? rect[0] : x > rect[2] ? rect[2] : x;
    y = y < rect[1] ? rect[1] : y > rect[3] ? rect[3] : y;
    if (y > SCR_H - 1) y = SCR_H - 1;
    if (x > SCR_W - 1) x = SCR_W - 1;
    bool moved = x != ptr_x || y != ptr_y;
    ptr_x = x; ptr_y = y;
    if (moved) { cursor_x = x; cursor_y = y; }
    if (held < 0 && b) { held = b & 1 ? 0 : 1; post(2, held); }
    else if (held >= 0 && !(b >> held & 1)) { post(1, held); held = -1; }
    else if (held >= 0 && moved) post(4, held);
    ptr_buttons = b;
}

static u32 coresys(int fn, u32 *d, u32 a0) {             // the pointer driver, cdi_coresys
    switch (fn) {
    case 0:
        for (int i = ev_out; i != ev_in; i = (i + 1) % 32) {
            if (!(ev[i].type & d[3])) continue;
            u32 type = ev[i].type;
            wr32(a0, type); wr16(a0 + 4, ev[i].x); wr16(a0 + 6, ev[i].y);
            wr8(a0 + 8, ev[i].button); wr8(a0 + 9, 0); wr32(a0 + 10, ev[i].tick);
            ev_out = (i + 1) % 32;
            return type;
        }
        idle();
        return 0;
    case 1:
        for (int i = ev_out; i != ev_in; i = (i + 1) % 32) if (ev[i].type & d[3]) return 1;
        idle();
        return 0;
    case 2: ev_out = ev_in; return 0;
    case 5: idle(); return held >= 0;
    case 6: wr16(a0, ptr_x); wr16(a0 + 2, ptr_y); return 0;
    case 13: for (int i = 0; i < 4; i++) rect[i] = rd16(a0 + i * 2); return 0;
    }
    return 0;
}

bool os9_find_button(int command, int *x, int *y) {
    u32 c = a5world ? rd32(a5world + G_CONTROLS) : 0;
    if (!c) return false;
    u32 rec = rd32(c + 4), n = rd16(c + 12);
    for (u32 i = 0; i < n && i < 256; i++, rec += 66)
        if (rd16(rec) == (u32)command && rd8(rec + 0x28) && rd8(rec + 0x29)) {
            *x = ((s16)rd16(rec + 24) + (s16)rd16(rec + 28)) / 2;
            *y = ((s16)rd16(rec + 26) + (s16)rd16(rec + 30)) / 2;
            return true;
        }
    return false;
}

#ifdef VIDEO_DEBUG
void os9_buttons(void) {
    u32 c = rd32(a5world + G_CONTROLS), rec = rd32(c + 4);
    for (u32 i = 0; i < rd16(c + 12) && i < 256; i++, rec += 66)
        printf("%u: %#x (%d,%d)-(%d,%d) %x %x\n", i, rd16(rec), (s16)rd16(rec + 24), (s16)rd16(rec + 26), (s16)rd16(rec + 28), (s16)rd16(rec + 30), rd8(rec + 40), rd8(rec + 41));
}
#endif

// ---- system calls ----
static int device(bool set, u32 *d, u32 a0) {            // I$SetStt and I$GetStt; returns an error or 0
    int p = d[0] & 0xFFFF, code = d[1] & 0xFFFF;
    if (p >= 16 || !path[p].kind) return E_BPNUM;
    if (!set) switch (code) {
        case 2: d[2] = path[p].kind == P_SAVE ? save_size : path[p].size; return 0;
        case 5: d[2] = path[p].pos; return 0;
        case 59: cpu.r[8] = sound_map_info(d[3]); return 0;
        case 89: d[0] = ptr_buttons; d[1] = (u32)ptr_x * 2 << 16 | ptr_y * 2; idle(); return 0;
        default: return E_UNKSVC;
    }
    switch (code) {
    case 2: if (path[p].kind == P_SAVE) { save_size = d[2] < sizeof save ? d[2] : sizeof save; store_save(); } return 0;
    case 45: return start_play(p, a0);
    case 49: if (play.on) { sound_cd_stop(); play_end(0); } return 0;
    case 55: case 90: case 0x91: return 0;
    case 59: {
        u32 mem;
        if (d[2] == 0) { d[0] = sound_map_create(d[3], d[4], &mem); cpu.r[8] = mem; }
        else if (d[2] == 1) sound_map_play(d[3], a0);
        else sound_map_stop();
        return 0;
    }
    case 60: sound_map_loop(d[3], d[4], d[5], d[6]); return 0;
    case 61: sound_atten(d[3]); return 0;
    case 82: gc_call(d[2], d, a0); return 0;
    case 86: return dc_call(d[2], d, a0);
    case 89: if (d[2] == 3) { ptr_x = (d[3] >> 16) / 2; ptr_y = (d[3] & 0xFFFF) / 2; } return 0;
    case 0x999: d[0] = coresys(d[2], d, a0); return 0;
    }
    return E_UNKSVC;
}

static void message(u32 a, u32 n) {
    u32 i = 0;
    for (; i < n && i < sizeof os9_message - 1; i++) { int c = rd8(a + i); if (!c || c == '\r') break; os9_message[i] = c; }
    os9_message[i] = 0;
}

static int spins;

void os9_call(int fn) {
    u32 *d = cpu.r, *a = cpu.r + 8;
    int err = 0, p = d[0] & 0xFFFF, n;
    char name[128];
    if (fn >= 0x88 && fn <= 0x8C && (p >= 16 || (p > 2 && !path[p].kind))) err = E_BPNUM;
    else switch (fn) {
    case 0x00: case 0x01: err = E_MNF; break;            // no other modules: the program copes, and skips the bumper
    case 0x02: case 0x1D: break;
    case 0x03: case 0x05: case 0x04: err = E_MNF; break;
    case 0x06: os9_exited = true; cpu.stop = true; break;
    case 0x07: err = E_NORAM; break;
    case 0x09: icpt_pc = a[0]; icpt_a6 = a[6]; break;
    case 0x0A:                                           // sleep: 0 for ever, 1 one turn, top bit for 1/256 s
        if (sig_n) break;
        if (!d[0]) state = SLEEP_FOREVER;
        else { state = SLEEP; wake = ticks() + (d[0] >> 31 ? ((d[0] & 0x7FFFFFFF) * 100 + 255) / 256 : d[0]); }
        cpu.stop = true;
        break;
    case 0x1FF:                                          // GetTicks
        d[0] = ticks(); a5world = a[5];
        cpu.pc = rd32(a[7]); a[7] += 4;
        if (++spins > 8) { spins = 0; idle(); }
        return;
    case 0x1FD: {                                        // OS9BlockMove(from, to, bytes): the busiest routine, done natively
        u32 from = bus(rd32(a[7] + 4)), to = bus(rd32(a[7] + 8)), len = rd32(a[7] + 12);
        if (len < RAM_SIZE && from + len <= RAM_SIZE && to + len <= RAM_SIZE) memmove(ram + to, ram + from, len);
        cpu.pc = rd32(a[7]); a[7] += 4;
        return;
    }
    case 0x1FE:                                          // CME..PlayHelpMsg, and the link instruction replaced here
        os9_help = rd32(a[7] + 8);
        a[7] -= 4; wr32(a[7], a[6]); a[6] = a[7]; a[7] -= 0xC8;
        return;
    case 0x1E: cpu = saved; in_signal = false; cpu.stop = true; return;
    case 0x28: case 0x5C: {
        u32 m = d[0] == 0xFFFFFFFF ? 0 : os9_malloc(d[0]);
        if (m) a[2] = m; else err = E_NORAM;
        break;
    }
    case 0x29: case 0x57: break;
    case 0x83: case 0x84:
        for (n = 0; n < 127 && rd8(a[0] + n) > 32; n++) name[n] = rd8(a[0] + n);
        name[n] = 0;
        n = open_path(name, fn == 0x83);
        if (n < 0) err = -n; else { d[0] = n; a[0] += strlen(name); }
        break;
    case 0x87: save_size = 0; store_save(); break;
    case 0x88: path[p].pos = d[1]; break;
    case 0x89: case 0x8B:
        n = read_path(p, a[0], d[1], fn == 0x8B);
        if (n < 0) err = -n; else d[1] = n;
        break;
    case 0x8A: case 0x8C:
        if (p <= 2) { message(a[0], d[1]); break; }
        if (path[p].kind != P_SAVE) { err = E_UNKSVC; break; }
        for (u32 i = 0; i < d[1] && path[p].pos < sizeof save; i++) save[path[p].pos++] = rd8(a[0] + i);
        if (path[p].pos > save_size) save_size = path[p].pos;
        store_save();
        break;
    case 0x8D: err = device(false, d, a[0]); break;
    case 0x8E: err = device(true, d, a[0]); break;
    case 0x8F: if (p > 2 && p < 16) path[p].kind = P_NONE; break;
    default:
        snprintf(os9_message, sizeof os9_message, "system call %02X", fn);
        err = E_UNKSVC;
    }
    if (err) { d[1] = err; cpu.c = 1; } else cpu.c = 0;
}

// ---- starting up and running ----
const char *os9_boot(void) {
    u32 lba, size;
    if (!ram && !(ram = malloc(RAM_SIZE))) return "out of memory";
    memset(ram, 0, RAM_SIZE);
    memset(&cpu, 0, sizeof cpu); memset(path, 0, sizeof path); memset(&play, 0, sizeof play);
    sig_n = 0; in_signal = false; state = RUN; us_left = 0; ev_in = ev_out = 0; held = -1; icpt_pc = 0; a5world = 0;
    os9_exited = false; os9_help = -1; os9_message[0] = 0;
    ptr_x = 192; ptr_y = 120;
    if (!disc_find("cdi_cmebcase1", &lba, &size)) return "the program is not on this disc";
    for (u32 i = 0; i * 2048 < size; i++) {
        const u8 *s = disc_sector(lba + i);
        if (!s) return "could not read the program";
        memcpy(ram + MODULE + i * 2048, s + 4, 2048);
    }
    u32 len = rd32(MODULE + 4);
    if (rd16(MODULE) != 0x4AFC || len > size || rd32(MODULE + len - 4) << 8 != PROGRAM_CRC << 8)
        return "this is another version of the disc";
    heap = (MODULE + size + 2048 + 255) & ~255u;
    video_reset(); sound_reset();
    u32 mem = rd32(MODULE + 0x38), stack = rd32(MODULE + 0x3C) + 0x4000, data = os9_malloc(mem + stack);
    u32 idata = MODULE + rd32(MODULE + 0x40), refs = MODULE + rd32(MODULE + 0x44);
    u32 at = rd32(idata), n = rd32(idata + 4);
    memcpy(ram + data + at, ram + idata + 8, n);
    for (int k = 0; k < 2; k++) {                        // pointers to code, then pointers to data
        for (;;) {
            u32 hi = rd16(refs), cnt = rd16(refs + 2);
            refs += 4;
            if (!hi && !cnt) break;
            for (; cnt; cnt--, refs += 2) { u32 q = data + (hi << 16 | rd16(refs)); wr32(q, rd32(q) + (k ? data : MODULE)); }
        }
    }
    wr32(0, GLOB);
    u32 top = data + mem + stack - 16;
    cpu.r[0] = 2; cpu.r[2] = 128; cpu.r[3] = 3; cpu.r[6] = mem + stack;
    cpu.r[9] = top; cpu.r[11] = MODULE; cpu.r[13] = top; cpu.r[14] = data + 0x8000; cpu.r[15] = top;
    cpu.pc = MODULE + rd32(MODULE + 0x30);
    cpu.z = 1;
    wr16(MODULE + AT_GETTICKS, 0x4E40); wr16(MODULE + AT_GETTICKS + 2, 0x1FF);     // watch for waiting loops
    wr16(MODULE + AT_PLAYHELP, 0x4E40); wr16(MODULE + AT_PLAYHELP + 2, 0x1FE);     // and for spoken help
    wr16(MODULE + AT_BLOCKMOVE, 0x4E40); wr16(MODULE + AT_BLOCKMOVE + 2, 0x1FD);
    return NULL;
}

static int polls;                                        // how often the program asked for news this tick

void os9_frame(const Pad *pad, u32 usec, int budget) {
    os9_executed = 0;
    pointer(pad);
    us_left += usec;
    if (us_left > 100000) us_left = 100000;
    int steps = us_left / 10000;
    for (int s = 0; s < steps && !os9_exited && !cpu.fault; s++) {
        us_left -= 10000;
        wr32(GLOB + 0x54, ticks() + 1);
        if (play.on)
            for (play.us += 10000; play.on && play.us >= 13333; play.us -= 13333) if (!play_sector()) break;
        polls = 0;
        for (int left = budget / steps; left > 0 && !os9_exited && !cpu.fault; ) {
            if (sig_n && icpt_pc && !in_signal) {
                saved = cpu; in_signal = true; state = RUN;
                cpu.r[1] = sig_queue[0]; cpu.r[14] = icpt_a6; cpu.pc = icpt_pc;
                memmove(sig_queue, sig_queue + 1, --sig_n * sizeof sig_queue[0]);
            }
            if (state != RUN) {
                if (state == SLEEP && (s32)(ticks() - wake) >= 0) state = RUN;
                else break;
            }
            int n = cpu_run(left);
            left -= n; os9_executed += n;
            if (os9_idle) { os9_idle = false; if (++polls > 1) break; }
        }
    }
}
