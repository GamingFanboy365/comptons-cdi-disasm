// Runs the program without a console, from a script on standard input. For testing.
//   wait N | move X Y | click X Y [button] | press COMMAND | shot FILE.ppm | trace | dump | buttons
//   find TEXT
#define _GNU_SOURCE
#include <stdio.h>
#include <stdlib.h>
#include "../source/core.h"

void video_dump(void), os9_buttons(void);
static u16 fb[SCR_W * SCR_H];
static u8 dirty[SCR_H];
static Pad pad = {192, 120, 0};
static FILE *wav;
static u32 most, frames;
static double total, lines;

static void frame(void) {
    os9_frame(&pad, 16715, 200000);
    static s16 snd[2 * 640];
    sound_mix(snd, 632);
    if (wav) fwrite(snd, 4, 632, wav);
    static int n;
    static u16 whole[SCR_W * SCR_H];
    if (++n % 3 == 0) { lines += video_render(whole, dirty); memcpy(fb, whole, sizeof fb); }
    if (os9_executed > most) most = os9_executed;
    total += os9_executed; frames++;
}
static void run(int n) { while (n-- > 0 && !cpu.fault && !os9_exited) frame(); }

int main(int argc, char **argv) {
    const char *e = argc > 1 ? disc_open_files(argv[1]) : "usage: host FOLDER-or-disc.bin [save] [sound.raw]";
    if (argc > 1 && e) e = disc_open(argv[1]);
    if (argc > 2) save_path = argv[2];
    if (argc > 3) wav = fopen(argv[3], "wb");
    if (!e) e = os9_boot();
    if (e) { fprintf(stderr, "%s\n", e); return 1; }
    char l[200], name[100];
    int x, y, b;
    while (fgets(l, sizeof l, stdin)) {
        if (sscanf(l, "wait %d", &x) == 1) run(x);
        else if (sscanf(l, "move %d %d", &x, &y) == 2) { pad.x = x; pad.y = y; run(2); }
        else if (sscanf(l, "press %i", &x) == 1) {
            if (!os9_find_button(x, &pad.x, &pad.y)) printf("no button %#x\n", x);
            else { run(3); pad.buttons = 1; run(5); pad.buttons = 0; run(3); }
        }
        else if (sscanf(l, "click %d %d", &x, &y) == 2) {
            b = 1; sscanf(l, "click %d %d %d", &x, &y, &b);
            pad.x = x; pad.y = y; run(3); pad.buttons = b; run(5); pad.buttons = 0; run(3);
        }
        else if (l[0] == 'd') video_dump();
        else if (l[0] == 'b') os9_buttons();
        else if (sscanf(l, "find %99[^\n]", name) == 1) printf("%s: %s\n", name, memmem(ram, RAM_SIZE, name, strlen(name)) ? "in memory" : "not in memory");
        else if (sscanf(l, "shot %99s", name) == 1) {
            video_render(fb, dirty);
            FILE *f = fopen(name, "wb");
            fprintf(f, "P6 %d %d 255\n", SCR_W, SCR_H);
            for (int i = 0; i < SCR_W * SCR_H; i++) { fputc((fb[i] >> 11) * 255 / 31, f); fputc((fb[i] >> 5 & 63) * 255 / 63, f); fputc((fb[i] & 31) * 255 / 31, f); }
            fclose(f);
        }
        if (os9_help >= 0 && !hint_text(os9_help)) printf("no hint for help %d\n", os9_help);
        if (cpu.fault || os9_exited || l[0] == 't')
            printf("%s pc=%x (module %x) help=%d most=%u mean=%.0f lines=%.0f message=%s%s\n", cpu.fault ? cpu.fault : os9_exited ? "exited" : "ok",
                   cpu.fault_pc, (cpu.fault ? cpu.fault_pc : cpu.pc) - 0x1000, os9_help, most, total / (frames ? frames : 1), lines / (frames ? frames : 1) * 3, os9_message, "");
        if (cpu.fault || os9_exited) return 2;
        if (l[0] == 't') { most = 0; total = lines = frames = 0; }
    }
    return 0;
}
