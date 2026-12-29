// The 3DS side: screens, buttons, touch and sound. Everything runs on the main thread.
#include <3ds.h>
#include <stdio.h>
#include <stdlib.h>
#include <sys/stat.h>
#include "core.h"

u32 __stacksize__ = 256 * 1024;

#define FOLDER "sdmc:/3ds/comptons"
extern const u8 default_font_bin[];

// ---- log for tracking down trouble on a real console: make TRACE=1 ----
#ifdef TRACE
#include <stdarg.h>
static void trace(const char *f, ...) {                  // reopened each time, so it survives a freeze
    FILE *t = fopen(FOLDER "/trace.txt", "a");
    if (!t) return;
    va_list a; va_start(a, f);
    fprintf(t, "%8llu ", osGetTime() % 100000000); vfprintf(t, f, a); fputc('\n', t);
    va_end(a); fclose(t);
}
#else
#define trace(...) ((void)0)
#endif

#ifdef HWTEST
// A real console never comes back from waiting for the screen once HOME has taken it. Emulators do; hang like the real one.
void __real_gspWaitForEvent(GSPGPU_Event id, bool next);
void __wrap_gspWaitForEvent(GSPGPU_Event id, bool next) {
    if (!gspHasGpuRight()) { trace("HANG: waited without the screen"); for (;;) svcSleepThread(1000000000LL); }
    __real_gspWaitForEvent(id, next);
}
#endif

// ---- screens ----
static u16 picture[SCR_W * SCR_H];

static u16 *screen(gfxScreen_t s) { return (u16 *)gfxGetFramebuffer(s, GFX_LEFT, NULL, NULL); }
static inline u16 mid(u16 a, u16 b) { return ((a & 0xF7DE) >> 1) + ((b & 0xF7DE) >> 1); }

static void show(const u8 *dirty) {
    u16 *top = screen(GFX_TOP) + 8 * 240, *bottom = screen(GFX_BOTTOM);
    for (int from = 0; from < SCR_H; from += 6) {        // six lines at a time: five on the lower screen
        bool any = false;
        for (int i = 0; i < 6; i++) any |= dirty[from + i];
        if (!any) continue;
        const u16 *l = picture + from * SCR_W;
        u16 *t = top + 239 - from, *b = bottom + 239 - from / 6 * 5;
        for (int x = 0; x < SCR_W; x++, l++, t += 240) {
            u16 p0 = l[0], p1 = l[SCR_W], p2 = l[SCR_W * 2], p3 = l[SCR_W * 3], p4 = l[SCR_W * 4], p5 = l[SCR_W * 5];
            t[0] = p0; t[-1] = p1; t[-2] = p2; t[-3] = p3; t[-4] = p4; t[-5] = p5;
            int k = x % 6;
            if (k == 3) {
                b -= 240;
                b[0] = mid(b[0], p0); b[-1] = mid(b[-1], p1); b[-2] = mid(b[-2], mid(p2, p3)); b[-3] = mid(b[-3], p4); b[-4] = mid(b[-4], p5);
            } else { b[0] = p0; b[-1] = p1; b[-2] = mid(p2, p3); b[-3] = p4; b[-4] = p5; }
            b += 240;
        }
    }
}

static void text(int x, int y, const char *s, u16 col) {
    u16 *fb = screen(GFX_BOTTOM);
    int x0 = x;
    for (; *s; s++) {
        if (*s == '\n') { x = x0; y += 9; continue; }
        const u8 *g = default_font_bin + (u8)*s * 8;
        for (int j = 0; j < 8 && y + j < 240; j++)
            for (int i = 0; i < 8 && x + i < 320; i++) if (g[j] >> (7 - i) & 1) fb[(x + i) * 240 + 239 - y - j] = col;
        x += 8;
    }
}
static void clear(int y0, u16 col) {
    u16 *fb = screen(GFX_BOTTOM);
    for (int x = 0; x < 320; x++) for (int y = y0; y < 240; y++) fb[x * 240 + 239 - y] = col;
}
static void legend(const char *hint) {
    clear(200, 0x18C5);
    if (hint) { text(4, 206, hint, 0xFFE0); return; }
    text(4, 204, "A button 1   B button 2   Touch: tap", 0xFFFF);
    text(4, 216, "X help    Y back    L/R page or next", 0xC618);
    text(4, 228, "SELECT main menu         START quit", 0xC618);
}

static void stop_with(const char *what, const char *why, const char *more) {
    clear(0, 0x18C5);
    text(8, 20, "Compton's Interactive Encyclopedia", 0xFFFF);
    text(8, 50, what, 0xFFE0);
    text(8, 62, why, 0xFFE0);
    text(8, 74, more, 0xFFE0);
    text(8, 100, "This is the empty program. Pack your\nown disc into it on a computer with\n\n  tools/make_3dsx.py\n\nor save a raw image of the disc as\n\n  /3ds/comptons/disc.bin", 0xC618);
    text(8, 210, "START to quit", 0xFFFF);
    gfxFlushBuffers();
    trace("stopped: %s %s %s", what, why, more);
    while (aptMainLoop()) {
        hidScanInput();
        if (hidKeysDown() & KEY_START) break;
        gspWaitForVBlank();
    }
}

// ---- sound ----
#define BUFS 8
#define BUF_LEN 1024
static ndspWaveBuf wave[BUFS];
static s16 *samples;
static bool dsp;

static void sound_open(void) {
    if (R_FAILED(ndspInit())) return;                    // no DSP firmware on the SD card: stay silent
    samples = linearAlloc(BUFS * BUF_LEN * 4);
    if (!samples) { ndspExit(); return; }
    ndspSetOutputMode(NDSP_OUTPUT_STEREO);
    ndspChnSetFormat(0, NDSP_FORMAT_STEREO_PCM16);
    ndspChnSetInterp(0, NDSP_INTERP_LINEAR);
    ndspChnSetRate(0, SND_RATE);
    for (int i = 0; i < BUFS; i++) { wave[i].data_pcm16 = samples + i * BUF_LEN * 2; wave[i].nsamples = BUF_LEN; wave[i].status = NDSP_WBUF_DONE; }
    dsp = true;
}
static void sound_feed(u32 usec) {
    static int next;
    static u32 rest;
    if (!dsp) {                                          // the program still waits for its sounds to end
        static s16 lost[2 * 512];
        rest += usec;
        for (; rest >= 512 * 1000000ull / SND_RATE; rest -= 512 * 1000000ull / SND_RATE) sound_mix(lost, 512);
        return;
    }
    for (int i = 0; i < BUFS && wave[next].status == NDSP_WBUF_DONE; i++, next = (next + 1) % BUFS) {
        sound_mix(wave[next].data_pcm16, BUF_LEN);
        DSP_FlushDataCache(wave[next].data_pcm16, BUF_LEN * 4);
        ndspChnWaveBufAdd(0, &wave[next]);
    }
}
static void sound_close(void) {
    if (!dsp) return;
    ndspChnWaveBufClear(0);
    ndspExit();
    linearFree(samples);
}

// ---- buttons ----
// A tap or a shortcut goes to its place, waits a moment, presses, lets go, and a shortcut then returns.
static Pad pad = {192, 120, 0};
static struct { int step, x, y, button, back_x, back_y; bool touch; } act;

static bool shortcut(int command, int button) {
    int x, y;
    if (act.step || !os9_find_button(command, &x, &y)) return false;
    act.step = 1; act.x = x; act.y = y; act.button = button; act.back_x = pad.x; act.back_y = pad.y; act.touch = false;
    return true;
}

static void buttons(u32 down, u32 held) {
    static int fx, fy, ramp;
    touchPosition t;
    circlePosition c;
    if (held & KEY_TOUCH) {
        hidTouchRead(&t);
        if (t.py < 200) {
            if (down & KEY_TOUCH && !act.step) { act.step = 1; act.button = 1; act.touch = true; }
            if (act.touch) { act.x = t.px * 6 / 5; act.y = t.py * 6 / 5; }
        }
    }
    if (down & KEY_X) shortcut(0x102, 1);
    if (down & KEY_Y) shortcut(0x100, 1);
    if (down & KEY_SELECT) shortcut(0x101, 1);
    if (down & KEY_L && !shortcut(1, 2)) shortcut(0x132, 1);
    if (down & KEY_R && !shortcut(2, 2)) shortcut(0x131, 1);
    if (act.step) {
        pad.x = act.x; pad.y = act.y;
        pad.buttons = act.step >= 4 && act.step < 9 ? act.button : 0;
        if (act.step == 8 && act.touch && held & KEY_TOUCH) return;     // dragging
        if (++act.step > 12) { act.step = 0; if (!act.touch) { pad.x = act.back_x; pad.y = act.back_y; } }
        return;
    }
    hidCircleRead(&c);
    int dx = abs(c.dx) > 20 ? c.dx * 3 : 0, dy = abs(c.dy) > 20 ? -c.dy * 3 : 0;            // 1/128 of a dot
    int slow = held & (KEY_DLEFT | KEY_DRIGHT | KEY_DUP | KEY_DDOWN) ? (ramp < 40 ? ++ramp : ramp) * 5 + 60 : (ramp = 0);
    dx += (held & KEY_DRIGHT ? slow : 0) - (held & KEY_DLEFT ? slow : 0);
    dy += (held & KEY_DDOWN ? slow : 0) - (held & KEY_DUP ? slow : 0);
    fx += dx; fy += dy;
    pad.x += fx / 128; fx %= 128; pad.y += fy / 128; fy %= 128;
    pad.x = pad.x < 0 ? 0 : pad.x > SCR_W - 1 ? SCR_W - 1 : pad.x;
    pad.y = pad.y < 0 ? 0 : pad.y > SCR_H - 1 ? SCR_H - 1 : pad.y;
    pad.buttons = (held & KEY_A ? 1 : 0) | (held & KEY_B ? 2 : 0);
}

int main(void) {
    osSetSpeedupEnable(true);
    gfxInitDefault();
    gfxSetScreenFormat(GFX_TOP, GSP_RGB565_OES); gfxSetScreenFormat(GFX_BOTTOM, GSP_RGB565_OES);
    gfxSetDoubleBuffering(GFX_TOP, false); gfxSetDoubleBuffering(GFX_BOTTOM, false);
    gfxSwapBuffers();
    memset(screen(GFX_TOP), 0, 400 * 240 * 2);
    clear(0, 0);
    mkdir("sdmc:/3ds", 0777); mkdir(FOLDER, 0777);
    save_path = FOLDER "/bookmarks.dat";
    trace("start");
    legend("Reading the disc...");
    gfxFlushBuffers();

    bool packed = R_SUCCEEDED(romfsInit());              // the disc's files, inside this very .3dsx
    const char *e = packed ? disc_open_files("romfs:") : "not packed";
    trace("files inside: %s", e ? e : "yes");
    if (e) e = disc_open(FOLDER "/disc.bin");
    if (e) stop_with("The encyclopedia is not in this file.", "disc.bin on the SD card:", e);
    else if ((e = os9_boot())) stop_with("The program did not start:", e, "");
    else {
        sound_open();
        trace("booted, sound %d", dsp);
        const char *shown = "";
        static u8 dirty[SCR_H];
        u64 last = svcGetSystemTick(), drawn = 0;
        u32 cost = 0, frames = 0, notice = dsp ? 0 : 480;
        float speed = 4000;                              // instructions per millisecond, measured as we go
        while (aptMainLoop()) {
            hidScanInput();
            u32 down = hidKeysDown();
            if (down & KEY_START) break;
            buttons(down, hidKeysHeld());

            u64 now = svcGetSystemTick();
            u32 usec = (now - last) * 1000000 / SYSCLOCK_ARM11;
            if (usec > 100000) usec = 100000;            // back from HOME or sleep
            last = now;
            sound_feed(usec);
            os9_frame(&pad, usec, speed * 13);
            float ms = (svcGetSystemTick() - now) * 1000.0f / SYSCLOCK_ARM11;
#ifdef TRACE
            static float busy_ms, busy_n;
            if (os9_executed > 20000) { busy_ms += ms; busy_n += os9_executed; }
            if (frames % 300 == 299) { trace("busy: %d instructions in %d ms = %d/ms", (int)busy_n, (int)busy_ms, (int)(busy_n / (busy_ms + .001f))); busy_ms = busy_n = 0; }
#endif
            if (os9_executed > 5000 && ms > 0) speed += (os9_executed / ms - speed) / 8;
            sound_feed(0);

            u64 before = svcGetSystemTick();
            if (before - drawn > cost) {                 // drawing takes at most about half the time
                if (video_render(picture, dirty)) show(dirty);
                const char *hint = os9_help >= 0 ? hint_text(os9_help) : NULL;
                if (notice && !hint) { notice--; hint = "No sound: the DSP firmware is missing.\nRun DSP1 once to save it (see readme)."; }
                if (hint != shown) legend(shown = hint);
                gfxFlushBuffers();
                drawn = svcGetSystemTick();
                cost = drawn - before;
            }
            if (++frames % 300 == 0) trace("frame %lu speed %d/ms draw %lu us help %d", frames, (int)speed, (u32)(cost * 1000000ull / SYSCLOCK_ARM11), os9_help);
            if (cpu.fault) { stop_with("The program stopped:", cpu.fault, ""); break; }
            if (os9_exited) break;
#ifdef HWTEST
            if (frames == 1200) { trace("closing from HOME"); GSPGPU_ReleaseRight(); break; }
#endif
            gspWaitForVBlank();
        }
        trace("leaving");
        sound_close();
    }
    if (packed) romfsExit();
    gfxExit();
    trace("done");
    return 0;
}
