# Progress

Written by `tools/progress.py` from a real disc image; do not edit by hand.

| Goal | Progress | Measured as |
|---|---|---|
| **Overall** | `####################` 100.0% | plain average of the next three rows |
| Disassembly | `####################` 100.0% | 203,422 of 203,422 bytes in modules that rebuild byte for byte |
| Understanding | `####################` 100.0% | 723 of 723 named functions described in [functions.tsv](docs/functions.tsv); 114 of those are trivial (system call wrappers, empty methods) |
| Assets | `####################` 100.0% | 304,495 of 304,495 `COMPTON` sectors in files the extractor decodes |
| 3DS port (`.3dsx`) | `##################..`  94.1% | 16 of 17 parts work, in an emulator; left: a run on a real console |

## Modules

| Module | Size | Matching | Code | Data | Raw bytes left in code |
|---|--:|--:|--:|--:|--:|
| `cdi_cmebcase` | 189,086 | 100.0% | 177,382 | 6,920 | 20 |
| `cdi_coresys` | 2,816 | 100.0% | 2,390 | 329 | 414 |
| `cdi_bumper` | 11,520 | 100.0% | 9,862 | 1,306 | 126 |

Header parity and CRC are computed by `tools/build.py`, not copied. Bytes kept as raw words are instructions GNU as would encode differently; the instruction is in the comment.

"Matching" does not mean "understood". The function names come from the symbol file on the disc, so the Understanding row matters more. It counts functions with a one-line description, written from reading the code, some of it only in outline. None has been checked by running the program.

## Asset files

| File | Sectors | Extracted |
|---|--:|---|
| `comptonres.rsrc` | 1,280 | yes |
| `DISCANIMATIONS.RTR` | 1,564 | yes |
| `ARTICLES` | 29,027 | yes |
| `DICTIONARY` | 16,569 | yes |
| `TIMELINE` | 928 | yes |
| `TOPICTREE` | 780 | yes |
| `SEARCH` | 8,542 | yes |
| `ATLAS.DAT` | 213 | yes |
| `ATLAS_LABELS` | 34 | yes |
| `FTimeMachFuture.RTR` | 3,217 | yes |
| `FTimeMachPast.RTR` | 3,217 | yes |
| `STimeMachFuture.RTR` | 6,529 | yes |
| `STimeMachPast.RTR` | 6,529 | yes |
| `SLIDESHOWS` | 26,129 | yes |
| `SOUNDS` | 12,429 | yes |
| `PICTURES` | 77,842 | yes |
| `CREDITS` | 684 | yes |
| `HELP` | 2,849 | yes |
| `MOVIES` | 83,802 | yes |
| `ANIMATIONS` | 22,331 | yes |
