# Options > ULTIMATE SETTINGS

A page of our own settings, opened from the main Options page as SOUND and KEY CONFIG are
(Alan, 2026-12-28: "Ultimate settings >", a page like the button settings, with the attract mode, mph or
kph, and the coach, and room for more; and Daytona USA's drone liveries as an option).

| Row | Values | Kept in | Read by |
|---|---|---|---|
| ATTRACT MODE | ORIGINAL, CCE, RANDOM | SHARED_ATTRACT; SHARED_ATTRACT_RANDOM is 1 for RANDOM | the attract (docs/attract.md) |
| SPEED | KPH, MPH | SHARED_SPEED_UNIT | the race's speedometer |
| COACH | ORIGINAL, CCE | SHARED_COACH | the race's coach |
| DRONES | ORIGINAL, CCE | SHARED_DRONES | the race as it loads the drones: their shape and paint |

The first value of each is what a save from before the page has: all these bytes read 0 there.

## Adding a row

1. Take a byte of the save's extra part that is still free (docs/backup.md) and name it in
   src/shared.s, with 0 as today's behavior.
2. Add a line to ROWS in tools/options_ultimate.py: the label, that name, the values from 0 on, and None.
3. Read the byte where the setting matters.

The page counts, draws and steps the rows from that table, and leaving Options saves them. Every letter but
B, F, J, Q, V, W, Y and Z has its place in LETTERS; a new one is cut from another of the main page's
words. Nine settings fit at LINE_STEP 4 with EXIT below them, more at 3.

## How it is made

- src/menu/options/ultimate_page.s is the page: options_step's row 15h (EXIT is 16h now). It has no words or
  settings of its own.
- tools/options_ultimate.py puts its table, words and heading at 002B3000, behind the other two tools'
  blocks in OPT.DAT, which Options loads whole.
- The words' characters go to VRAM 25E11660 on, right behind the main page's, when Options opens and when
  the Sound page, which writes over them, is left (load_ultimate_chars).
- To make room for the row, the main page's others stand a line higher.

## The speedometer

src/race/hud/speed_unit.s turns the km/h that draw_speed gets into mph, to the nearest, and picks the sign.
CCE's HUD has an mph sign beside its Km/h one, which nothing used.

## Checked

2026-12-28, in Mednafen, each from a fresh boot; not yet on a Saturn:

- Every row stepped, and the way into the Sound and Key Config pages and back, with nothing left on the screen.
- RANDOM, MPH and the CCE coach come back after a power cycle.
- A save of the build before this page, its attract on CCE, loads: CCE on the page, the other rows at their first value.
- MPH in a one-player and a two-player race.
- RANDOM through seven demos on all five courses: CCE, CCE, ORIGINAL four times, CCE, with each one's own song.
- make test (the driving test's 66 drives the same) and make check.

With the coach's and the drones' branches merged in, the same day:

- A fresh save starts on the first value of every row.
- DRONES at ORIGINAL on the page: the next race has 95's paint.
- COACH to CCE, an arcade race, back to ORIGINAL, another, to CCE again, a time attack: each loaded the chosen sound file.
- A linked race on Three Seven with another coach and other drones on each console, 400 ticks: each loaded its own, and the
  players' and the computer's cars were in the same places on both.

After Alan's play test, the same day: the row on the main page says "Press A or C button", as SOUND's and KEY CONFIG's do.
DRONES starts on ORIGINAL, in a byte of its own, so that a test disc's save has ORIGINAL too, whatever it had. The words' plates
are made anew round their letters (outline): the L, cut from HANDLING, had brought a hole in the plate along. Checked: A and C
both open the page; a fresh save and one with the old byte at 1 race DUSA's drones; CCE stays after a power cycle and races CCE's.
