# Finds

- **The symbols shipped.** `cdi_cmebcase.stb` is a debugger file with 724 names. Its CRC matches the program's.
- **A Mac in disguise.** The program is OS-9/68000 but lives in a Mac-style A5 world: a jump table above A5, and
  packed globals below it unpacked by `_DataInit`. The interface art sits in a Mac-like resource file (`PLTE`,
  `FONT`, `TEXT`, `Btn `). The class design (`CBureaucrat`, `SetGopher`, `CApplication`) closely follows Symantec's
  [THINK Class Library](https://www.vintageapple.org/macprogramming/pdf/Mastering_the_Think_Class_Library_1995.pdf).
  That is a resemblance, not proof of shared code.
- **Titles have easter eggs for sorting.** `PrepareName` spells numbers out so they sort alphabetically, with special
  cases for 1080, 1984, 2001 and 1812 ("EIGHTEENTWELVE"). It also reads Roman numerals.
- **It knows a little grammar.** Click a word in an article and `CFlexion` looks it up, then tries again with endings
  stripped, then with endings added, then turning "-ing" into "-e".
- **Search is a base-26 number.** The first six letters of a title become one number, which picks the index page.
- **It has a screen saver.** `CME..DimScreen` fades both picture planes until the pointer moves.
- **`PlayPimaBumper`** runs the Philips logo. The disc label's publisher is "Philips I.M.A.".
- **Exactly 100,000 search rows and exactly 6,000 pictures.** Both look like limits someone filled up to, but that is
  a guess. The search table is dated two minutes before the master itself.
- **The blurb disagrees with the disc.** `Abstract` promises 100 slide shows and 120 musical segments. The indexes
  hold 53 and 158.
- **The disc never says "Interactive" in its label.** The volume is "Compton's Multimedia Encyclopedia"; only the
  title screen has the retail name.
- **Movies ignore their own size.** The index says 384x240. `CMovie..GotoMovie` hard-codes 136x90, played at about
  15 frames a second and doubled on screen.
- **Time travel is a fast or slow film.** There are `F` and `S` versions of the past and future trips, the `S` ones
  twice as long. The code confirms it: press play twice and it switches from `S` to `F`.
- **Going back in time is a second film.** The console cannot play backwards, so each trip was pressed again in reverse order.
- **Clickable film.** Every time machine frame carries the positions of the cards flying past, so a click can hit one.
- **The present moved.** The table of time periods ends at "1986-1992", but the screen says "1986-1994". The same table has a
  period called "1945-1050".
- **Nothing is ever deleted.** The program's C++ `delete` does nothing at all. Objects come out of one 38,000-byte block, and
  if it runs out you get "class overflow".
- **Roman numerals stop at X.** `Roman` knows only I, V and X, so it cannot read an L, C, D or M.
- **Twelve bookmarks.** They live in the player's own memory, in a file that starts with `DEADFACE`. A 13th pushes out the oldest.
- **Blank sectors are not blank.** They hold the CD scrambler sequence, what you get by scrambling zeros once too often.

## The atlas

- **It is a real globe.** Every coast is a vector line, projected onto a sphere on each redraw. To find where you
  clicked, `CAtlasMap..Walk` guesses a spot, tries its eight neighbours and moves closer until it hits the pixel.
- **The sea is paint-bucketed.** 1,022 points mark where to pour the blue.
- **Letters draw themselves.** Each character of a font is a small machine-code routine (`GDrawText` calls it).
- **The map predates its disc.** Transkei, Ciskei and Bophuthatswana are labelled, though they were
  [absorbed back into South Africa in April 1994](https://www.worldstatesmen.org/South_African_homelands.html).
- **Stretched names are typed that way**: "B R A Z I L I A N   H I G H L A N D S", "g r e a t   p l a i n s".
- **Two spellings of one country.** The map says "Bosnia and Herzegovina", its index "BOSNIA AND HERCEGOVINA".

## Spelling, as shipped

"An error occured while reading the disc", "please eject **the the** disc" (split over two lines), "There is **no
enough** room to create the bookmark", "American **Kestral**", and in the code `Miscelleanous: ss_play error`.

There is also `*** class overflow ***`, printed on the way into `PanicExit`.
