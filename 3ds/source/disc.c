// Reads the raw 2352-byte-per-sector track of the user's own disc.
#include <stdio.h>
#include <strings.h>
#include "core.h"

#define RAW 2352
#define AHEAD 16                                         // sectors per read from the SD card
#define SLOTS 8
static FILE *f;
static u8 cache[SLOTS][AHEAD * RAW];
static u32 cached[SLOTS], used[SLOTS], clock_;

static const u8 *raw(u32 lba) {
    u32 at = lba / AHEAD, s = 0;
    for (u32 i = 0; i < SLOTS; i++) {
        if (cached[i] == at + 1) { used[i] = ++clock_; return cache[i] + lba % AHEAD * RAW; }
        if (used[i] < used[s]) s = i;
    }
    cached[s] = 0;
    memset(cache[s], 0, sizeof cache[s]);
    if (fseek(f, (long)at * AHEAD * RAW, SEEK_SET)) return NULL;
    size_t got = fread(cache[s], 1, sizeof cache[s], f);
    if (got < (lba % AHEAD + 1) * RAW) return NULL;
    cached[s] = at + 1; used[s] = ++clock_;
    return cache[s] + lba % AHEAD * RAW;
}

const u8 *disc_sector(u32 lba) { const u8 *r = raw(lba); return r ? r + 20 : NULL; }

static u32 be32(const u8 *p) { return (u32)p[0] << 24 | p[1] << 16 | p[2] << 8 | p[3]; }

const char *disc_open(const char *path) {
    static const u8 sync[12] = {0, 255, 255, 255, 255, 255, 255, 255, 255, 255, 255, 0};
    if (f) fclose(f);
    memset(cached, 0, sizeof cached); memset(used, 0, sizeof used);
    f = fopen(path, "rb");
    if (!f) return "not found";
    setvbuf(f, NULL, _IONBF, 0);
    const u8 *r = raw(16);
    if (!r || memcmp(r, sync, 12)) return "not a raw disc image (2352 bytes per sector)";
    if (memcmp(r + 25, "CD-I ", 5)) return "not a CD-i disc";
    u32 lba, size;
    if (!disc_find("cdi_cmebcase1", &lba, &size) || !disc_find("COMPTON", &lba, &size))
        return "not Compton's Interactive Encyclopedia";
    return NULL;
}

bool disc_find(const char *name, u32 *lba, u32 *size) {
    const u8 *r = disc_sector(16);
    if (!r) return false;
    u32 table = be32(r + 4 + 0x94);
    if (!(r = disc_sector(table))) return false;
    u32 dir = be32(r + 4 + 2);
    for (u32 n = 1, i = 0; i < n; i++) {
        if (!(r = disc_sector(dir + i))) return false;
        for (const u8 *p = r + 4; p < r + 4 + 2048 && p[0]; p += p[0]) {
            if (i == 0 && p == r + 4) n = (be32(p + 14) + 2047) / 2048;
            if (p[32] == strlen(name) && !strncasecmp((const char *)p + 33, name, p[32])) {
                *lba = be32(p + 6); *size = be32(p + 14);
                return true;
            }
        }
    }
    return false;
}
