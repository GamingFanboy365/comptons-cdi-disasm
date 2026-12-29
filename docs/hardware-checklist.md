# Real-hardware checklist for the 3DS port

An emulator forgives things a real 3DS does not. Go through this before giving out a build.
The idea, and several of the entries, come from bugs that were met on a real New 3DS XL in the VirtuaNES 3DS project
(which has its own check script; the code here is separate).

**State: no build of this port has been run on a real console yet.** The last table is where that gets filled in.

## 1. Automatic checks

```bash
python3 3ds/check_hardware.py
```

```bash
3ds/test/hardware_paths.sh azahar_libretro.so disc.bin
```

The first reads the source, the Makefile and the built file. The second runs a special `make HWTEST=1` build in the Azahar
emulator, in which waiting for a screen that HOME has taken away hangs, as it does on a console. Both must pass.

## 2. The traps

| Trap | What happens on a real console | How this port avoids it | Checked by |
|---|---|---|---|
| Ignoring the result of `aptMainLoop()` | Closing from HOME hangs on "Closing software" | It is the condition of every loop | script |
| Waiting for the screen after HOME took it | Hangs for ever; emulators signal it anyway | No waiting after the loop ends | HWTEST |
| Calling `aptExit`, `srvExit`, `hidExit` and the like | "An error has occurred" on quitting, because libctru does it too | Never called | script |
| Raw threads (`svcCreateThread`) | The program is stopped when such a thread uses the C library | There are no threads at all | script |
| Flags shared with a thread, without `volatile` or locks | Works in a debug build, hangs in a fast one | There are no threads at all | script |
| DSP firmware not on the SD card | `ndspInit` fails; carrying on regardless crashes or hangs | Checked; the port runs silently and says why | script, HWTEST |
| Sound buffers in ordinary memory, or not flushed | Silence or crackling | `linearAlloc`, and `DSP_FlushDataCache` before queueing | script |
| Screen buffers not flushed | Black or stale stripes | `gfxFlushBuffers` after each drawing | script |
| Big local arrays | The main thread's stack overflows: random crashes | 256 KB stack; functions using over 16 KB of it do not compile | script, compiler |
| A function that ends without returning its value | Runs on into other code | `-Werror=return-type` | script, compiler |
| Unaligned reads | Can crash, depending on the instruction | Longs are read as two aligned words; `-mno-unaligned-access` | script, compiler |
| A `.3dsx` of 710 MB | Unknown. Only the program part should be loaded, and the files read as needed, but we found [one report from 2015](https://gbatemp.net/threads/release-emunand9-open-source-emunand-formatter-manager.405921/post-5943945) of a program whose files stopped working above 64 MB | If it fails: the empty `.3dsx` with `/3ds/comptons/disc.bin` avoids it | by hand |
| Giving out a packed build | It contains the encyclopedia | `*.3dsx` is never committed; the empty one is about 240 KB | by hand |
| Giving out a test build | Closes itself after 20 seconds | The script looks inside the built file | script |
| File name case, or a file missing | Opens on one system and not on another | The packer writes the names and an index; a missing disc gives a message | HWTEST |

## 3. By hand, on a console

Emulators can't show these. Use a `make TRACE=1` build: it writes `/3ds/comptons/trace.txt`, line by line, so the log survives
a freeze. The last line says how far it got; the `frame` lines say how fast it runs.

- [ ] The packed 710 MB `.3dsx` starts from the Homebrew Launcher and shows the title
- [ ] The empty one with `disc.bin` does too
- [ ] The welcome message is heard without crackling
- [ ] HOME during music or a video: the sound stops, and both are right again on returning
- [ ] HOME, then close: back at the HOME menu within a few seconds
- [ ] Closing the lid during a video, and opening it again
- [ ] START quits, from the main menu and during a video
- [ ] A video plays without the sound breaking up (this is the heaviest thing for the SD card)
- [ ] Zooming the atlas: how many seconds?
- [ ] A bookmark is still there after quitting and starting again
- [ ] The empty `.3dsx` without `disc.bin`: the message appears, and START quits
- [ ] Without `/3ds/dspfirm.cdc`: "No sound" appears, and everything else works

| Date | Console | Build | Result |
|---|---|---|---|
| | original 3DS or 2DS | | not tried yet |
| | New 3DS or New 2DS XL | | not tried yet |

## Adding an entry

When something works in the emulator and fails on a console: write down the cause here, add a rule to
`3ds/check_hardware.py` if the source can show it, and plant the mistake once to see that the rule finds it.
