# The disc

*Compton's Interactive Encyclopedia* is a multimedia encyclopedia for Philips CD-i players, driven entirely with
a pointer. The World of CD-i lists two releases: the [original](https://www.theworldofcdi.com/cd-i_encyclopedia/2690/)
(1992, ISG Production / Philips Media) and a
[revised one](https://www.theworldofcdi.com/cd-i_encyclopedia/comptons-interactive-encyclopedia-revised) (1995,
Digital Video Cartridge "optional"). The disc studied here was mastered on 1995-06-29 at 13:47:13. The site lists
two US catalogue numbers for 1995, and nothing on the disc says which one this is.

## Screens

Main menu, Search, Contents (pictures, sounds, movies, slide shows), Article, Dictionary, Topic Tree, Atlas,
Time Machine, Bookmark, Help and Credits. Each is a C++ class (`CSearch`, `CAtlasMap`, `CTimeMachTravel`...).

## Files

| File | Bytes | What |
|---|--:|---|
| `Copyright`, `Abstract`, `Bibliography` | small | text; credits Compton's NewMedia and ISG Productions of Orlando |
| `cdi_cmebcase1` | 192,512 | the program, with the driver `cdi_coresys` appended |
| `cdi_cmebcase.stb` | 19,978 | its symbol table |
| `cdi_bumper`, `cdi_bumpdata`, `bumper.rtf` | 1.3 MB | Philips logo sequence, a separate program dated 1993-01-29 |
| `COMPTON` | 623,607,808 | everything else, a container of 20 virtual files |

## In numbers

| Database | Records | | Database | Records |
|---|--:|---|---|--:|
| Article index | 35,013 | | Pictures | 6,000 |
| Dictionary | 78,955 | | Sounds | 158 |
| Search table | 100,000 | | Slide shows | 53 |
| Time line | 1,157 | | Movies | 26 |
| Topic tree | 1,376 | | Animations | 9 |
| Atlas labels | 1,062 | | | |

These are index records, not unique items: one article can have several entries.
