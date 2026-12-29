// ADPCM from the disc and from sound maps, mixed at 37800 Hz.
#include "core.h"

#define FIFO 65536                                       // stereo frames, a power of two
static s16 fifo[FIFO][2];
static u32 head, tail;
static bool cd_started;
static int prev[2][2];
static int gain = 256;

static struct { u32 mem, desc, groups, status; u32 start, end, count; bool playing; } map;
static s16 grp[8 * 28][2];
static int grp_pos, grp_len, grp_rep, map_prev[2][2];

static const s16 k0[4] = {0, 240, 460, 392}, k1[4] = {0, 0, -208, -220};

void sound_reset(void) { head = tail = 0; cd_started = false; memset(&map, 0, sizeof map); gain = 256; }

// One 128-byte sound group, 4 bits a sample. Returns frames; *rep is how often each repeats to reach 37800 Hz.
static int decode(const u8 *g, u8 coding, int hist[2][2], s16 out[][2], int *rep) {
    bool stereo = coding & 1;
    int n = 0;
    *rep = coding & 4 ? 2 : 1;
    if (coding & 0x30) return -1;                        // 8-bit level A is not on this disc
    for (int u = 0; u < 8; u++) {
        int par = g[4 + (u & 3) + (u >> 2) * 8], range = par & 15, f = par >> 4 & 3, ch = stereo ? u & 1 : 0;
        int a = hist[ch][0], b = hist[ch][1], at = stereo ? (u >> 1) * 28 : u * 28;
        if (range > 12) range = 12;
        for (int i = 0; i < 28; i++) {
            int d = g[16 + i * 4 + (u >> 1)];
            d = (s8)((u & 1 ? d >> 4 : d) << 4) >> 4;
            int s = d * (1 << (12 - range)) + ((a * k0[f] + b * k1[f] + 128) >> 8);
            s = s < -32768 ? -32768 : s > 32767 ? 32767 : s;
            b = a; a = s;
            out[at + i][ch] = s;
            if (!stereo) out[at + i][1] = s;
        }
        hist[ch][0] = a; hist[ch][1] = b;
        n += 28;
    }
    return stereo ? n / 2 : n;
}

void sound_cd_sector(const u8 *data, u8 coding) {
    s16 tmp[8 * 28][2];
    int rep;
    for (int g = 0; g < 18; g++) {
        int n = decode(data + g * 128, coding, prev, tmp, &rep);
        if (n < 0) return;
        if (head - tail + n * rep > FIFO) return;
        for (int i = 0; i < n; i++)
            for (int r = 0; r < rep; r++, head++) { fifo[head % FIFO][0] = tmp[i][0]; fifo[head % FIFO][1] = tmp[i][1]; }
    }
}
void sound_cd_stop(void) { tail = head; cd_started = false; memset(prev, 0, sizeof prev); }
bool sound_cd_busy(void) { return head != tail; }

void sound_atten(u32 a) {                                // left to left: 0 loudest, 128 and up silent, in dB
    static const u8 tenth[10] = {100, 89, 79, 71, 63, 56, 50, 45, 40, 35};
    u32 l = a >> 24;
    gain = 256;
    if (l >= 128) { gain = 0; return; }
    for (; l >= 10; l -= 10) gain = gain * 81 / 256;
    gain = gain * tenth[l] / 100;
}

u32 sound_map_create(u32 mode, u32 groups, u32 *mem) {
    (void)mode;
    if (!map.desc) { map.desc = os9_malloc(64); map.mem = os9_malloc(groups * 128 + 16); }
    map.groups = groups;
    wr32(map.desc + 0xA, map.mem); wr32(map.desc + 0xE, groups * 128); wr32(map.desc + 0x12, map.mem);
    *mem = map.mem;
    return 1;
}
u32 sound_map_info(u32 id) { (void)id; return map.desc; }
void sound_map_loop(u32 id, u32 start, u32 end, u32 count) { (void)id; map.start = start; map.end = end; map.count = count; }
void sound_map_play(u32 id, u32 status) {
    (void)id;
    map.playing = true; map.status = status;
    grp_pos = grp_len = 0; memset(map_prev, 0, sizeof map_prev);
    if (status) wr16(status, 0);
}
static void map_end(void) {
    map.playing = false;
    if (map.status) { wr16(map.status, 0x100); if (rd16(map.status + 2)) os9_signal(rd16(map.status + 2)); }
}
void sound_map_stop(void) { if (map.playing) map_end(); map.count = 0; }

static bool map_group(void) {
    u32 base = rd32(map.desc + 0xA), at = rd32(map.desc + 0x12), total = rd16(map.desc + 0x1A);
    u32 g = (at - base) / 128;
    // The loop end names the first group of the last sector to play.
    if (map.count && map.end && g >= map.end + 18 && g < total + 18) { map.count--; g = map.start; if (!map.count) { map_end(); return false; } }
    if (g >= total) { map_end(); return false; }
    grp_len = decode(ram + bus(base + g * 128), rd8(map.desc + 0x1E), map_prev, grp, &grp_rep) * grp_rep;
    grp_pos = 0;
    if (grp_len <= 0) { map_end(); return false; }
    wr32(map.desc + 0x12, base + (g + 1) * 128); wr16(map.desc + 0x1C, g + 1);
    return true;
}

void sound_mix(s16 *out, int frames) {
    // Wait for more than one sector before starting, so the next is always there in time. A short sound never gets that far.
    static int waited;
    if (cd_started || head == tail) waited = 0;
    else if (head - tail > 12000 || (waited += frames) > SND_RATE / 2) cd_started = true;
    for (int i = 0; i < frames; i++) {
        int l = 0, r = 0;
        if (cd_started) { if (tail != head) { l = fifo[tail % FIFO][0]; r = fifo[tail % FIFO][1]; tail++; } else cd_started = false; }
        if (map.playing && (grp_pos < grp_len || map_group())) { l += grp[grp_pos / grp_rep][0]; r += grp[grp_pos / grp_rep][1]; grp_pos++; }
        l = l * gain >> 8; r = r * gain >> 8;
        out[i * 2] = l < -32768 ? -32768 : l > 32767 ? 32767 : l;
        out[i * 2 + 1] = r < -32768 ? -32768 : r > 32767 ? 32767 : r;
    }
}
