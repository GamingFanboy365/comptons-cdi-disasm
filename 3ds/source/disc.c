// Finds and reads the encyclopedia: from the disc's files (packed in the .3dsx by tools/make_3dsx.py), or from a raw disc image.
#include <stdio.h>
#include <strings.h>
#include "core.h"

#define RAW 2352                                         // a sector in a disc image
#define PACKED 2328                                      // a sector in a packed file: without sync, address and first subheader
#define AHEAD 16                                         // sectors per read from the SD card
#define SLOTS 8

static FILE *image;
static struct { char kind, path[256]; u32 lba, size, count; FILE *f; } part[48];     // kinds: P plain, S sectors, D folder
static int parts;

static struct { u8 data[AHEAD * RAW]; u32 group, used; int stride, skip; } slot[SLOTS];
static u32 clock_;

static bool read_at(FILE *f, u32 at, void *to, u32 n) { return f && !fseek(f, (long)at, SEEK_SET) && fread(to, 1, n, f) == n; }

static bool read_part(u32 lba, u32 n, u8 *to) {          // n sectors that are all in one file
    for (int i = 0; i < parts; i++) {
        if (part[i].kind == 'D' || lba < part[i].lba || lba + n > part[i].lba + part[i].count) continue;
        if (!part[i].f) {
            part[i].f = fopen(part[i].path, "rb");
            if (part[i].f) setvbuf(part[i].f, NULL, _IONBF, 0);
        }
        u32 at = lba - part[i].lba;
        if (part[i].kind == 'S') return read_at(part[i].f, at * PACKED, to, n * PACKED);
        for (u32 k = 0; k < n; k++, at++) {
            u32 left = part[i].size - at * 2048;
            if (!read_at(part[i].f, at * 2048, to + k * PACKED + 4, left < 2048 ? left : 2048)) return false;
            to[k * PACKED + 2] = SUB_DATA;
        }
        return true;
    }
    return false;
}

const u8 *disc_sector(u32 lba) {
    u32 group = lba / AHEAD, in = lba % AHEAD, s = 0;
    for (u32 i = 0; i < SLOTS; i++) {
        if (slot[i].group == group + 1) { slot[i].used = ++clock_; return slot[i].data + in * slot[i].stride + slot[i].skip; }
        if (slot[i].used < slot[s].used) s = i;
    }
    slot[s].group = 0; slot[s].used = ++clock_;
    memset(slot[s].data, 0, sizeof slot[s].data);
    if (image) {
        slot[s].stride = RAW; slot[s].skip = 20;
        if (fseek(image, (long)(group * AHEAD * RAW), SEEK_SET) || fread(slot[s].data, 1, AHEAD * RAW, image) < (in + 1) * RAW) return NULL;
    } else {
        slot[s].stride = PACKED; slot[s].skip = 0;
        if (!read_part(group * AHEAD, AHEAD, slot[s].data)) {   // the group touches two files: one sector at a time
            memset(slot[s].data, 0, sizeof slot[s].data);
            for (u32 i = 0; i < AHEAD; i++)
                if (!read_part(group * AHEAD + i, 1, slot[s].data + i * PACKED) && i == in) return NULL;
        }
    }
    slot[s].group = group + 1;
    return slot[s].data + in * slot[s].stride + slot[s].skip;
}

const char *disc_open_files(const char *folder) {
    char line[256], name[64];
    snprintf(line, sizeof line, "%.200s/index.txt", folder);
    FILE *f = fopen(line, "r");
    if (!f) return "not found";
    memset(slot, 0, sizeof slot);
    for (parts = 0; parts < 48 && fgets(line, sizeof line, f); parts++) {
        unsigned lba, size;
        if (sscanf(line, "%c %u %u %40s", &part[parts].kind, &lba, &size, name) != 4) break;
        part[parts].lba = lba; part[parts].size = size; part[parts].f = NULL;
        part[parts].count = part[parts].kind == 'S' ? size : (size + 2047) / 2048;
        snprintf(part[parts].path, sizeof part[parts].path, "%.200s/%.40s", folder, name);
    }
    fclose(f);
    u32 lba, size;
    if (!disc_find("cdi_cmebcase1", &lba, &size) || !disc_find("COMPTON", &lba, &size)) return "files are missing";
    return NULL;
}

static u32 be32(const u8 *p) { return (u32)p[0] << 24 | p[1] << 16 | p[2] << 8 | p[3]; }

const char *disc_open(const char *path) {
    static const u8 sync[12] = {0, 255, 255, 255, 255, 255, 255, 255, 255, 255, 255, 0};
    u8 head[12];
    if (image) fclose(image);
    parts = 0;
    memset(slot, 0, sizeof slot);
    image = fopen(path, "rb");
    if (!image) return "not found";
    setvbuf(image, NULL, _IONBF, 0);
    if (!read_at(image, 16 * RAW, head, 12) || memcmp(head, sync, 12)) return "not a raw disc image (2352 bytes per sector)";
    const u8 *r = disc_sector(16);
    if (!r || memcmp(r + 5, "CD-I ", 5)) return "not a CD-i disc";
    u32 lba, size;
    if (!disc_find("cdi_cmebcase1", &lba, &size) || !disc_find("COMPTON", &lba, &size))
        return "not Compton's Interactive Encyclopedia";
    return NULL;
}

bool disc_find(const char *name, u32 *lba, u32 *size) {
    for (int i = 0; i < parts; i++) {
        const char *base = strrchr(part[i].path, '/') + 1;
        if (strcasecmp(base, name)) continue;
        *lba = part[i].lba; *size = part[i].kind == 'S' ? part[i].count * 2048 : part[i].size;
        return true;
    }
    if (!image) return false;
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
