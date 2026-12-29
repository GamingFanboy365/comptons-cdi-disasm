# The 3DS port

`3ds/` runs the **original program from your own disc** on a Nintendo 3DS with the Homebrew Launcher.
You end up with one `.3dsx` that has the encyclopedia's files inside it.

## Installing

`make` builds an empty `comptons.3dsx` with nothing from the disc in it. Pack your disc into it on a computer.
This needs only Python, and MAME's `chdman` if your image is a `.chd`:

```bash
python3 tools/make_3dsx.py "Compton's Interactive Encyclopedia (USA) (1995).chd" comptons.3dsx Comptons-full.3dsx
```

Copy `Comptons-full.3dsx` (about 710 MB) to `/3ds/` on the SD card. Nothing else is needed.
**It contains the whole encyclopedia, so keep it to yourself**; only the empty one may be passed on.

Inside, the files have the disc's own names and structure. `COMPTON` is one file on the disc but a file system of its own,
so it is a folder here:

```
romfs:/
  Abstract  Bibliography  Copyright  path_tbl
  cdi_cmebcase1  cdi_cmebcase.stb        the program and its symbols
  cdi_bumper  cdi_bumpdata  bumper.rtf   the Philips logo (not played)
  COMPTON/
    ARTICLES  DICTIONARY  TOPICTREE  TIMELINE  SEARCH  CREDITS
    PICTURES  SLIDESHOWS  MOVIES  ANIMATIONS  SOUNDS  HELP
    ATLAS.DAT  ATLAS_LABELS  comptonres.rsrc  DISCANIMATIONS.RTR
    FTimeMachFuture.RTR  FTimeMachPast.RTR  STimeMachFuture.RTR  STimeMachPast.RTR
    _directory                           COMPTON's own table of contents
  index.txt                              where each file was on the disc (added by the packer)
```

Give a folder's name instead of `Comptons-full.3dsx` to get the same files in a folder. In `COMPTON/` and `bumper.rtf` each sector
keeps its 4-byte subheader (file, channel, type, coding) before 2,324 bytes of data, because the program plays them by it.
For ordinary pictures, text and sound use `tools/extract.py`.

The empty `comptons.3dsx` also runs with a raw disc image next to it, saved as `/3ds/comptons/disc.bin`.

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
- `disc.c`: reads the packed files, or a disc image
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

All 305,236 sectors that belong to a file read the same from the packed files as from the disc image, and the packed `.3dsx` was run
with nothing else on the emulated SD card.

**Not tested: a real console.** The emulator suggests about 2.3 million 68000 instructions a second on an original 3DS, but it doesn't
copy the console's memory delays, so expect less. See [hardware-checklist.md](hardware-checklist.md).
