# Progress

Written by `tools/progress.py` from a real disc image; do not edit by hand.

| Goal | Progress | Measured as |
|---|---|---|
| **Overall** | `############........`  63.1% | plain average of the next three rows |
| Disassembly | `###################.`  97.5% | 198,243 of 203,422 module bytes reassemble identically |
| Understanding | `....................`   2.5% | 18 of 723 named functions described in [functions.tsv](docs/functions.tsv) |
| Assets | `#################...`  89.3% | 271,801 of 304,495 `COMPTON` sectors in files the extractor decodes |
| 3DS port (`.3dsx`) | `....................`   0.0% | not started; planned after the disassembly |

## Modules

| Module | Size | Matching | Code | Data | Raw bytes left in code |
|---|--:|--:|--:|--:|--:|
| `cdi_cmebcase` | 189,086 | 97.5% | 177,382 | 6,920 | 20 |
| `cdi_coresys` | 2,816 | 98.2% | 1,856 | 909 | 304 |
| `cdi_bumper` | 11,520 | 97.0% | 9,862 | 1,306 | 126 |

Not rebuilt yet: module headers, initialised-data and relocation tables, and CRCs. Those are the bytes missing from 100%.

"Matching" does not mean "understood". The function names come from the symbol file on the disc, so the Understanding row is the honest one.

## Asset files

| File | Sectors | Extracted |
|---|--:|---|
| `comptonres.rsrc` | 1,280 | yes |
| `DISCANIMATIONS.RTR` | 1,564 | no |
| `ARTICLES` | 29,027 | yes |
| `DICTIONARY` | 16,569 | yes |
| `TIMELINE` | 928 | yes |
| `TOPICTREE` | 780 | yes |
| `SEARCH` | 8,542 | index only |
| `ATLAS.DAT` | 213 | no |
| `ATLAS_LABELS` | 34 | index only |
| `FTimeMachFuture.RTR` | 3,217 | no |
| `FTimeMachPast.RTR` | 3,217 | no |
| `STimeMachFuture.RTR` | 6,529 | no |
| `STimeMachPast.RTR` | 6,529 | no |
| `SLIDESHOWS` | 26,129 | yes |
| `SOUNDS` | 12,429 | yes |
| `PICTURES` | 77,842 | yes |
| `CREDITS` | 684 | yes |
| `HELP` | 2,849 | no |
| `MOVIES` | 83,802 | yes |
| `ANIMATIONS` | 22,331 | yes |
