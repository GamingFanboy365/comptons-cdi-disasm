# Formats

All integers are big-endian. Code: `tools/cdidisc.py`, `compton.py`, `cdicodecs.py`, `extract.py`.

## Where this comes from

- The volume layout follows the [Green Book, chapter 3](https://icdia.co.uk/docs/GRNBK/BY_NUMBER/chap3).
- `COMPTON`'s formats were worked out from the program and checked over the whole disc: every record's own link,
  and every index count, agrees.
- Not confirmed against a published source: the subheader bits, the DYUV step table, the ADPCM filters and the OS-9/68000
  call numbers in `os9mod.py`. They rest on general knowledge and on this disc agreeing: pictures and films decode
  cleanly, and the calls sit in wrappers the symbol file names `open`, `close`, `read` and so on.

## `COMPTON`

32 directory entries of 36 bytes: `name[32]`, `u32` first sector. Data sectors are Form 2 (2,324 bytes).

A database starts with a header: name at 0x02, date at 0x10, first, last and hash page at 0x26, first data sector (`u16`) at 0x40,
data sector count at 0x42, record count at 0x46. Index pages hold a `u16` count, a `u32` page number, then records:

| Offset | Field |
|---|---|
| 0x00, 0x06, 0x0C | this, next and previous record, each `u32` page + `u16` slot |
| 0x12, 0x14 | key offset, record length |
| 0x16, 0x1A | first data sector, sector count |

The hash page holds one `u32` per index page, for the first key on that page: its first six letters as a base-26 number,
capitals or not, with anything that is not a letter left out. The top bit means the page before may hold a match too.
Computed and stored values agree for all 32 pages of `ATLAS_LABELS`.

`SEARCH` has 100,000 words. After the common part each record has the first entry's slot (`u8` at 0x20; the first data
sector is counted from the start of the data) and six `u16` counts at 0x22, one per kind. The data sectors hold a `u16` count
and 8-byte entries: `u16` page, `u8` slot, `u8` kind, `u16` line, `u16` column. Page and slot name a record in, by kind,
`ARTICLES`, `PICTURES`, `SLIDESHOWS`, `ANIMATIONS`, `MOVIES` or `SOUNDS`.
Check: all 1,438,573 entries point at a real record of their kind, and the kinds add up to the stored counts for every word.

`ATLAS_LABELS` has 1,062 places: `u32` number at 0x20, longitude and latitude in hundredths of a degree, zoom.

## Pictures

After the common part: width 0x28, height 0x2A, CLUT offset 0x32, data offset 0x34, size 0x3A, art code 0x3E,
type 0x46, starting Y, U, V 0x47. The art code is truncated and not unique.

| Type | Count | Encoding |
|---|--:|---|
| 100 | 3,013 | DYUV line pairs: the second line stores luma only and reuses the first's colour |
| 101 | 1,824 | luma nibbles only, two lines per byte row |
| 8 | 1,163 | RL7 run-length with a 128-colour CLUT |

## Text

A page is `u32` id, `u16` line count, `u32` first line, `u16` flag, `u16` line offsets, then Mac Roman runs. A zero byte
introduces a code: `7F` ends the line, values below `80` pick a style, and `80` and up are objects with a `u16` length
(`80` heading, `81`-`83` links, `86` horizontal position, `88` inline picture).

## Film and sound

- Film: 136x90 type-100 frames, 4 video sectors each, one frame per 5 sectors, alternating channels 0 and 1. Sound is on channel 2.
- Sound: mono ADPCM at 18.9 kHz (coding byte 0x04).
- Slide show: `u16` slide count at 8, then 24-byte slides from 12: `u32` number, width, height, sector offset, and sector
  count at 14. The narration sectors follow in the same range.
- `HELP`: 82 spoken messages on 16 interleaved audio channels. `BIN` 2 in resource segment 0 lists them as `s16` number,
  first sector, channel. Each runs to a sector with the end-of-record bit. The table accounts for every audio sector.
- `[FS]TimeMach*.RTR`: one frame per 5 sectors (15 a second), on channels 0, 1 and 2 in turn; the rest is filler. Sound is
  on channel 3. A frame is `u16` number, `u8` count of click boxes, `u8` time period (`FF` for none), up to three boxes of
  four `s16` from 6, and from 30 an RL7 picture, 384x112, shown from screen line 77. The coding byte says DYUV, but it is RL7.
  After it comes the tag `IDAT`, a `u32` length and the same picture again as far as it fits. Nothing reads that copy.
- `BIN` 256 and 257 in segment 9 give the frame where each of the 29 periods starts, for the fast and slow films.
- `DISCANIMATIONS.RTR`: six menu icons as raw 128-colour pixels, about 12.5 frames a second, sound on channel 2. `BIN` 256 in
  segment 1 lists them as `u32` first sector, `u16` width and height, `u32` frame size.

## `ATLAS.DAT`

A vector map: 3,416 lines, 1,084 labels and 1,022 water points. Coordinates are `s16` hundredths of a degree and
may run past 180 where a line crosses the date line.

The header has two (sector, count) pairs for the parts kept in memory, then from 0x10 seven 28-byte layer records:
layer number, then offset and size of the index, the detailed lines, and the simple lines (or label text).

| Layer | Contents | Index record |
|--:|---|---|
| 0 | labels | 62 bytes: `u32` number at 20, `u16` name offset at 36, latitude, longitude, `u8` kind, `u8` zoom |
| 1 | water points | 6 bytes: latitude, longitude, kind, zoom |
| 2, 3 | coasts, borders | 16 bytes: `u16` simple offset, `u32` detailed offset, `u8` simple count, `u8` detailed count, bounds |
| 4, 5 | rivers, states | 14 bytes: `u32` offset, `u8` count, a byte, bounds |
| 6 | sine and cosine table | `s16` pairs, 0 to 45 degrees in steps of 0.01 |

The label offsets are in hexadecimal. A line is a full longitude and latitude, then pairs of signed bytes, each a step from
the point before. The sea is not stored as shapes: the program draws the coasts and flood fills from the water points.
Label kinds, judged by the names: 0 state, 1 country, 2 capital, 3 US state capital, 4 city, 5 mountain, 6 river,
7 range, 8 island, 9 region, 10 water, 11 continent.

Check: the bounds computed from all 3,416 detailed lines equal the stored ones.

## `comptonres.rsrc`

`u16` segment count at 4, then 14-byte entries from 6: `u32` offset, `u16` resource count, `u32` size, `u32` end. Each segment starts with 24-byte
resource entries: type, `u16` id, `u16` flag, `u32` offset, `u32` size, width, height, coding. With flag 1, the offset is from the
start of the file, not the segment. `PLTE` is 4 bytes and then 128 RGB triplets.

## Modules

Standard OS-9 modules: sync 4AFC, header parity, 24-bit CRC. All three verify.
