# The 3DS port

`3ds/` builds `comptons.3dsx`, which runs the **original program from your own disc** on a Nintendo 3DS with the Homebrew Launcher.
It contains nothing from the disc.

## Installing

You need an image of your own disc as one raw file of 2352-byte sectors (about 700 MB). From a `.chd`:

```bash
chdman extractcd -i "Compton's Interactive Encyclopedia (USA) (1995).chd" -o disc.cue -ob disc.bin
```

Then on the SD card:

```
/3ds/comptons/comptons.3dsx
/3ds/comptons/disc.bin
```

For sound the console needs its DSP firmware in `/3ds/dspfirm.cdc`. If the port says "No sound", run
[DSP1](https://github.com/zoogie/DSP1) once; it saves the file from your own console.
Bookmarks are kept in `/3ds/comptons/bookmarks.dat`.

## Controls

| 3DS | CD-i | |
|---|---|---|
| Touch the lower screen | point and press button 1 | tap anything you see; drag the scroll bars |
| Circle Pad, or +Control Pad for fine steps | move the pointer | |
| **A** | button 1 | select; scroll |
| **B** | button 2 | on the scroll arrows: a whole page |
| **L** / **R** | button 2 on the arrows, or previous / next | page up and down; other picture, video or sound |
| **X** | the `?` button | then tap anything to hear what it does |
| **Y** | the back button | |
| **SELECT** | the main menu button | |
| **START** | | quit |

The top screen shows the picture dot for dot. The lower screen repeats it for touching, with the controls underneath.

**Texts about buttons.** The program has one: "Press any button to continue." becomes "Tap or press A/B to continue." while
loading. The other place is the spoken help ("Button 1 scrolls up. Button 2 skips a page."). The recordings stay as they are, and
while one plays the lower screen says the same thing for a 3DS ("A scrolls, B skips a page").

## How it works

- `m68k.c`: a 68000 interpreter
- `os9.c`: replaces CD-RTOS: files, memory, signals, timed disc plays, the pointer driver
- `video.c`: replaces the video chip: display control programs, DYUV, CLUT and run-length pictures, mixing and mattes.
  Only lines that changed are worked out again
- `sound.c`: ADPCM from the disc and from memory
- `disc.c`: finds and reads files in the disc image
- `hints.c`: the help texts in 3DS words
- `main_3ds.c`: the console: screens, touch, buttons, sound output

It only accepts this edition of the program (its checksum is compared), because three routines are replaced at fixed addresses:
reading the clock, copying memory, and starting spoken help are done or watched from outside.

## Building

With [devkitARM and libctru](https://devkitpro.org/wiki/Getting_Started):

```bash
make -C 3ds
```

## Testing without a console

`3ds/test/host.c` runs everything except `main_3ds.c` on a PC, from a script, and saves screenshots:

```bash
gcc -O2 -DVIDEO_DEBUG -o host 3ds/test/host.c 3ds/source/{m68k,os9,video,sound,disc,hints}.c -lm
```

```bash
printf 'wait 1100\nclick 142 170\nwait 300\nshot atlas.ppm\n' | ./host disc.bin
```

`3ds/test/azahar.c` does the same with the real `.3dsx` in the Azahar emulator.

## What was tested

In the emulator and in the PC build: main menu, search, topic tree, contents lists, articles, pictures, videos, animations, slide
shows, sounds, dictionary, atlas, time machine, bookmarks, help, credits and quitting. The spoken welcome matches
the extractor's decoding to within 4 steps in 32,768 after its first sector.

**Not tested: a real console.** The emulator suggests about 2.3 million 68000 instructions a second on an original 3DS, but it doesn't
copy the console's memory delays, so expect less. See [hardware-checklist.md](hardware-checklist.md).
