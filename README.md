# Compton's Interactive Encyclopedia (CD-i) disassembly

A reverse-engineering project for the 1995 US Philips CD-i release of *Compton's Interactive Encyclopedia*:
a byte-matching 68000 disassembly, notes on every file format, and an extractor for your own disc.

## Progress

<!-- progress -->
| Goal | Progress |
|---|---|
| **Overall** | `###################.`  99.1% |
| Disassembly | `####################` 100.0% |
| Understanding | `####################` 100.0% |
| Assets | `###################.`  97.2% |
| 3DS port (`.3dsx`) | `....................`   0.0% |
<!-- /progress -->

Measured from a real disc by `tools/progress.py`; [PROGRESS.md](PROGRESS.md) says what each row counts.

It is an unusually friendly target. Philips pressed the **complete symbol file** onto the retail disc, so all
724 symbols (`CText..SmoothScrollDown`, `PanicExit`, `PlayPimaBumper`...) are the real ones.

- [PROGRESS.md](PROGRESS.md): percentage tracker, measured from a real disc
- [docs/disc.md](docs/disc.md): what this encyclopedia is and what is on the disc
- [docs/finds.md](docs/finds.md): curiosities
- [docs/unused.md](docs/unused.md): unused and leftover content
- [docs/formats.md](docs/formats.md): file formats, and what is proven or assumed
- [docs/functions.tsv](docs/functions.tsv): what each function does, as it gets worked out
- `asm/`: the disassembly, one file per C++ class

## Bring your own disc

No disc data or extracted media is in this repository. You need your own dump.

```bash
pip install -r requirements.txt
```

```bash
python3 tools/extract.py "Compton's Interactive Encyclopedia (USA) (1995).chd" out
```

A raw 2352-byte `.bin` works too; `.chd` needs MAME's `chdman`. Movies become `.mp4` if `ffmpeg` is installed,
otherwise PNG frames plus a WAV. A full run takes under a minute on four cores and writes about 750 MB.
Add any of `files text pictures sounds slideshows movies resources atlas timemachine icons help` to extract only those.
`atlas` writes the world map as `atlas.geojson`, which most map software opens, and as `world.png`.

The image used here has a `.bin` SHA-1 of `2658301dc9ffaa60bad8292482b3593e6dba0c39`.

## Rebuild the disassembly

Needs GNU binutils for m68k (`binutils-m68k-linux-gnu` on Debian and Ubuntu) and a `.bin`:

```bash
python3 tools/disasm.py disc.bin asm
```

It regenerates `asm/`, builds each module again with `tools/build.py` and compares every byte. `tools/progress.py disc.bin` then
updates the tracker.

## Roadmap

1. Decode the word search index (`SEARCH`), and check the function descriptions in more depth.
2. Later: a `.3dsx` homebrew port, a pocket encyclopedia for the Nintendo 3DS that reads data extracted from
   your own disc.

## Licence

The CC0 licence covers this project's own tools and documentation. It does not cover the original program
that `asm/` is derived from, nor the encyclopedia's content; those belong to their owners.
