// Shared by the interpreter, the CD-RTOS replacement and the front ends. No 3DS headers in here.
#pragma once
#include <stdbool.h>
#include <stdint.h>
#include <string.h>

typedef uint8_t u8; typedef uint16_t u16; typedef uint32_t u32;
typedef int8_t s8; typedef int16_t s16; typedef int32_t s32;

#define RAM_SIZE 0x300000u
extern u8 *ram;

// ---- 68000 ----
typedef struct {
    u32 r[16];               // d0-d7, a0-a7
    u32 pc;
    u32 n, z, v, c, x;       // n: bit 31 is N.  z: zero means Z set.  v, c, x: 0 or 1
    bool stop;               // leave cpu_run at the next instruction
    const char *fault;       // set when the program did something we cannot run
    u32 fault_pc;
} Cpu;
extern Cpu cpu;
int cpu_run(int count);      // returns instructions executed
void os9_call(int fn);       // trap #0
u32 cpu_ccr(void);
void cpu_set_ccr(u32 v);

static inline u32 bus(u32 a) { a &= 0xFFFFFF; return a < RAM_SIZE - 4 ? a : RAM_SIZE - 4; }
static inline u32 rd8(u32 a) { return ram[bus(a)]; }
// Words sit on even addresses. Longs are read as two words, so the ARM never makes an unaligned access.
static inline u16 *word(u32 a) { return (u16 *)(void *)(ram + (bus(a) & ~1u)); }
static inline u32 rd16(u32 a) { return __builtin_bswap16(*word(a)); }
static inline u32 rd32(u32 a) { const u16 *p = word(a); return (u32)__builtin_bswap16(p[0]) << 16 | __builtin_bswap16(p[1]); }
static inline void wr8(u32 a, u32 v) { ram[bus(a)] = v; }
static inline void wr16(u32 a, u32 v) { *word(a) = __builtin_bswap16(v); }
static inline void wr32(u32 a, u32 v) { u16 *p = word(a); p[0] = __builtin_bswap16(v >> 16); p[1] = __builtin_bswap16(v); }

// ---- disc ----
enum { SUB_EOR = 1, SUB_VIDEO = 2, SUB_AUDIO = 4, SUB_DATA = 8, SUB_TRIGGER = 16, SUB_FORM2 = 32, SUB_EOF = 128 };
const char *disc_open(const char *path);                 // NULL, or what went wrong
const char *disc_open_files(const char *folder);          // the same for a folder with index.txt, see tools/make_3dsx.py
bool disc_find(const char *name, u32 *lba, u32 *size);
const u8 *disc_sector(u32 lba);                          // file, channel, submode, coding, then 2324 data bytes; NULL on error

// ---- video ----
#define SCR_W 384
#define SCR_H 240
void video_reset(void);
int dc_call(int fn, u32 *d, u32 a0);                     // 0 or an OS-9 error; may change d[0]
void gc_call(int fn, u32 *d, u32 a0);
int video_render(u16 *out, u8 *dirty);                   // RGB565, 384 wide; marks and counts the lines that changed
extern int cursor_x, cursor_y;

// ---- sound: mono or stereo at 37800 Hz ----
#define SND_RATE 37800
void sound_reset(void);
void sound_cd_sector(const u8 *data, u8 coding);
void sound_cd_stop(void);
bool sound_cd_busy(void);
void sound_atten(u32 v);
u32 sound_map_create(u32 mode, u32 groups, u32 *mem);
void sound_map_play(u32 id, u32 status);
void sound_map_stop(void);
u32 sound_map_info(u32 id);
void sound_map_loop(u32 id, u32 start, u32 end, u32 count);
void sound_mix(s16 *out, int frames);                    // interleaved stereo; also moves sound maps along

// ---- system ----
typedef struct { int x, y; int buttons; } Pad;           // x 0-383, y 0-239, bit 0 button 1, bit 1 button 2
extern const char *save_path;                            // where bookmarks go
const char *os9_boot(void);                              // NULL, or what went wrong
void os9_frame(const Pad *pad, u32 usec, int budget);    // one display frame
extern bool os9_exited, os9_idle;
extern char os9_message[256];                            // last text the program printed
const char *hint_text(int help);                         // what a spoken help message says, in 3DS terms
extern int os9_help;                                     // number of the help message being spoken, or -1
bool os9_find_button(int command, int *x, int *y);       // centre of a usable on-screen button
u32 os9_malloc(u32 n);
void os9_signal(u32 sig);
extern u32 os9_executed;                                 // instructions run in the last frame
