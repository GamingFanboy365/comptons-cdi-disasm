# Unused and leftover content

Each entry says how it was tested. "No reference found" is strong evidence, not proof.

## 178 figures nobody can see

`PICTURES` has 406 records titled `ZZZZZZZZ`. They are line drawings meant to appear inside articles and are hidden from
the picture list. **178 of them are never placed anywhere.** Two independent checks give the same 178: following every
inline-picture object in the articles, and searching the whole raw disc for each figure's code. They include maps,
bar charts, algebra worked examples, a whale and its skeleton, a pterosaur and a Newton's cradle. A few are
byte-identical copies of a used figure. Extract `pictures` and look in `figures/`.

## A video cartridge player with no play button

`CFMV` drives MPEG video on the Digital Video Cartridge, but only `Stop`, `IsPlayFinished` and `Continue` exist, with
wrappers for abort, continue and release. No function creates or starts an MPEG play, the global
that would hold the player is only ever written once, with zero, and no MPEG sectors were found in `COMPTON`.
So this is dead code. The revised release is listed as cartridge "optional", so it may come from work on another
version; that link is a guess.

## A second video screen

Resource segment 17 is a complete skin for the video screen, nearly the same as segment 16. Both the movie and the
animation screens select 16, and no code loads 17.

## An input recorder in the pointer driver

`cdi_coresys`, the custom pointer driver, answers 19 calls. The program only ever makes seven. The other twelve were
never wired up, and some are striking:

- **Record and replay.** `StartRecording` logs button presses and releases with timestamps into a buffer.
  `StartPlayback` feeds them back as if someone were holding the pointer. It would suit a self-running demo or
  automated testing.
- **Animated cursors.** `StartCursorAnim` cycles cursor shapes from a table.
- **Pointer acceleration, cut twice.** `SetPointerSpeed` stores a speed that nothing calls it to set, and the code that
  would use it (`PointerSpeedDead`) is jumped over by the instruction in front of it.

These names are ours; the driver has no symbols. Its polling starts by itself, so not calling `StartPolling` is no loss.

## Two help messages nobody can hear

The disc has 82 spoken help messages, found by number. Comparing the table with every place that asks for one leaves two that no
code requests: **4** (4.5 seconds, filed with the main menu's) and **201** (1.5 seconds, filed with the time machine's).
Extract `help` to get `help_0004.wav` and `help_0201.wav`. A speech recogniser, unchecked by ear, hears 201
say that it enters the time machine, and 4 introduce "Event highlights", the most important events of recent history. The main menu has
no such icon, so 4 looks like the voice for a feature that was dropped.

## A disabled preloader

`CResource..IResource` has code to keep screen artwork in spare memory, and `LoadSegment` knows how to use it. The
switch is set to zero immediately before it is tested, and nothing else sets it.

## Empty screen slots

`comptonres.rsrc` has 23 segments, about one per screen. Numbers 8, 10, 20 and 21 are empty. No code asks for them.

## Stubs in the atlas

`CAtlasMap..UserInterrupt` always returns 0, so a slow map redraw cannot be cut short. `CAtlasMap..SetKeyMap` is
empty but still called from `DoClick`.

## Leftovers

- `cdi_cmebcase.stb`, the symbol table, is not needed to run.
- `cdi_bumpdata` is on the disc twice: as a file, and again at offset 0x2D00 of `cdi_bumper`.
- The topic tree's first record is titled `AAAAAA`, apparently a developer's root entry.
- 41 of the 724 functions have no reference. All are C library and OS-9 wrappers (`mknod`, `_sysdbg`, `_setcrc`...)
  linked in with the rest. No encyclopedia function is unused by this test, which counts C++ tables as references.
- Every data sector of the ten databases belongs to some record, so no media is orphaned that way.
