// Runs a .3dsx in Azahar's libretro core without a window, from a script on standard input.
//   gcc -o azahar azahar.c -ldl
//   ./azahar azahar_libretro.so ../comptons.3dsx FOLDER    the SD card is FOLDER/Azahar/sdmc
//   wait FRAMES | key RETROPAD_NUMBER | tap X Y (lower screen) | shot FILE.ppm
// The software renderer is used, so no GPU is needed. NEW3DS=1 emulates a New 3DS.
#include <dlfcn.h>
#include <stdarg.h>
#include <stdbool.h>
#include <stdint.h>
#include <stdio.h>
#include <stdlib.h>
#include <string.h>
typedef struct {
    const char *key, *value;
} Var;
typedef struct {
    const char *path;
    const void *data;
    size_t size;
    const char *meta;
} Game;
typedef struct {
    unsigned bw, bh, mw, mh;
    float asp;
    double fps, rate;
} AV;
static const char *dir; // the emulator's folder: SD card in Azahar/sdmc
static uint16_t keys;   // RetroPad bits: B0 Y1 SELECT2 START3 up4 down5 left6 right7 A8 X9 L10 R11
static int tx = -1, ty, fmt;
static unsigned W, H;
static size_t P;
static uint8_t *fr;
static double peak;
static long nsamp;
static void lg(int l, const char *f, ...) {
    va_list a;
    va_start(a, f);
    if (l >= 1 || getenv("LRV"))
        vfprintf(stderr, f, a);
    va_end(a);
}
static bool env(unsigned c, void *d) {
    switch (c & 0xffff) {
    case 9:
    case 31:
    case 30:
        *(const char **)d = dir;
        return true;
    case 10:
        fmt = *(int *)d;
        return true;
    case 27:
        *(void **)d = (void *)lg;
        return true;
    case 15: {
        Var *v = d;
        const char *k = v->key, *r = NULL;
        if (!strcmp(k, "citra_graphics_api"))
            r = "Software";
        else if (!strcmp(k, "citra_layout_option"))
            r = "default";
        else if (!strcmp(k, "citra_resolution_factor"))
            r = "1";
        else if (!strcmp(k, "citra_is_new_3ds"))
            r = getenv("NEW3DS") ? "enabled" : "disabled";
        else if (!strcmp(k, "citra_use_cpu_jit"))
            r = "enabled";
        else if (!strcmp(k, "citra_use_virtual_sd"))
            r = "enabled";
        else if (!strcmp(k, "citra_use_libretro_save_path"))
            r = "LibRetro Default";
        else if (!strcmp(k, "citra_input_type"))
            r = "auto";
        else if (!strcmp(k, "citra_audio_emulation"))
            r = "hle";
        else if (!strcmp(k, "citra_enable_touch_touchscreen"))
            r = "enabled";
        else if (!strcmp(k, "citra_enable_mouse_touchscreen"))
            r = "enabled";
        else if (!strcmp(k, "citra_analog_function"))
            r = "c_stick_and_touchscreen";
        else if (!strcmp(k, "citra_cpu_clock_percentage"))
            r = "100";
        else if (!strcmp(k, "citra_region_value"))
            r = "Auto";
        else if (!strcmp(k, "citra_language_value"))
            r = "English";
        v->value = r;
        if (getenv("LRV"))
            fprintf(stderr, "var %s=%s\n", k, r ? r : "-");
        return r != NULL;
    }
    case 17:
        *(bool *)d = false;
        return true;
    case 52:
        *(unsigned *)d = 2;
        return true;
    case 16:
    case 53:
    case 54:
    case 67:
    case 68:
    case 11:
    case 35:
    case 18:
        return true;
    case 14:
        fprintf(stderr, "HW render asked\n");
        return false;
    }
    return false;
}
static void vid(const void *d, unsigned w, unsigned h, size_t p) {
    if (!d || d == (void *)-1)
        return;
    if (!fr || W != w || H != h) {
        fr = realloc(fr, p * h);
        W = w;
        H = h;
        P = p;
    }
    memcpy(fr, d, p * h);
}
static void aud(const int16_t *d, size_t n) {
    for (size_t i = 0; i < n * 2; i++) {
        double v = abs(d[i]);
        if (v > peak)
            peak = v;
    }
    nsamp += n;
}
static size_t aub(const int16_t *d, size_t n) {
    aud(d, n);
    return n;
}
static void au1(int16_t l, int16_t r) {
    int16_t d[2] = {l, r};
    aud(d, 1);
}
static void poll(void) {}
static int16_t inp(unsigned port, unsigned dev, unsigned idx, unsigned id) {
    if (port)
        return 0;
    dev &= 255;
    if (dev == 1)
        return id == 256 ? keys : keys >> id & 1;
    if (dev == 6 || dev == 2) {
        if (tx < 0)
            return 0;
        if (dev == 6) {
            if (idx)
                return 0;
            if (id == 2)
                return 1;
            if (id == 3)
                return 1;
            int px = 40 + tx, py = 240 + ty;
            if (id == 0)
                return (px * 2 - (int)W) * 32767 / (int)W;
            if (id == 1)
                return (py * 2 - (int)H) * 32767 / (int)H;
        }
    }
    return 0;
}
#define S(n) *(void **)&n = dlsym(h, #n)
int main(int c, char **v) {
    dir = v[3];
    void *h = dlopen(v[1], RTLD_NOW);
    if (!h) {
        puts(dlerror());
        return 1;
    }
    void (*retro_set_environment)(void *), (*retro_set_video_refresh)(void *), (*retro_set_audio_sample)(void *),
        (*retro_set_audio_sample_batch)(void *), (*retro_set_input_poll)(void *), (*retro_set_input_state)(void *),
        (*retro_init)(void), (*retro_run)(void), (*retro_unload_game)(void), (*retro_get_system_av_info)(AV *);
    bool (*retro_load_game)(Game *);
    S(retro_set_environment);
    S(retro_set_video_refresh);
    S(retro_set_audio_sample);
    S(retro_set_audio_sample_batch);
    S(retro_set_input_poll);
    S(retro_set_input_state);
    S(retro_init);
    S(retro_run);
    S(retro_unload_game);
    S(retro_load_game);
    S(retro_get_system_av_info);
    retro_set_environment(env);
    retro_set_video_refresh(vid);
    retro_set_audio_sample(au1);
    retro_set_audio_sample_batch(aub);
    retro_set_input_poll(poll);
    retro_set_input_state(inp);
    retro_init();
    Game g = {v[2], 0, 0, 0};
    if (!retro_load_game(&g)) {
        puts("load failed");
        return 1;
    }
    AV av;
    retro_get_system_av_info(&av);
    printf("fps %.2f %ux%u\n", av.fps, av.bw, av.bh);
    fflush(stdout);
    char l[200], n[100];
    int a, b;
    while (fgets(l, 200, stdin)) {
        if (sscanf(l, "wait %d", &a) == 1) {
            peak = 0;
            while (a--)
                retro_run();
        } else if (sscanf(l, "key %d", &a) == 1) {
            keys = 1 << a;
            for (int i = 0; i < 8; i++)
                retro_run();
            keys = 0;
            for (int i = 0; i < 20; i++)
                retro_run();
        } else if (sscanf(l, "tap %d %d", &a, &b) == 2) {
            tx = a;
            ty = b;
            for (int i = 0; i < 8; i++)
                retro_run();
            tx = -1;
            for (int i = 0; i < 20; i++)
                retro_run();
        } else if (sscanf(l, "shot %99s", n) == 1) {
            FILE *f = fopen(n, "wb");
            fprintf(f, "P6 %u %u 255\n", W, H);
            for (unsigned y = 0; y < H; y++)
                for (unsigned x = 0; x < W; x++) {
                    if (fmt == 1) {
                        uint32_t q = ((uint32_t *)(fr + y * P))[x];
                        fputc(q >> 16, f);
                        fputc(q >> 8, f);
                        fputc(q, f);
                    } else {
                        uint16_t q = ((uint16_t *)(fr + y * P))[x];
                        fputc((q >> 11) * 8, f);
                        fputc((q >> 5 & 63) * 4, f);
                        fputc((q & 31) * 8, f);
                    }
                }
            fclose(f);
            printf("%s peak sound %.0f samples %ld\n", n, peak, nsamp);
            fflush(stdout);
        }
    }
    retro_unload_game();
    return 0;
}
