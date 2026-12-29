# The arcade's computer cars

What the cars of the arcade Daytona USA do, read from its program, and what of it `arcade_ai`
(`src/race/ai/arcade_ai.c`) gives Circuit Edition's cars. The aim is races where the other cars notice
the player: tk1sbiglove called CCE's "drone-y" (OPEN_ISSUES.md, Handling).

## Reading the arcade's program

The ROM is MAME's `daytona` (Daytona USA, Revision A, 1994), `external_resources/daytona.zip`; every chip's checksum
matches MAME's. The board is Sega's Model 2 with an Intel i960KB, which Ghidra doesn't know, so
`tools/i960dis.py` lists it:

    python tools/i960dis.py external_resources/daytona_arcade dis 13ccc

`external_resources/daytona_arcade` has the program's chips put together: `maincpu.bin` (at 0) and `main_data.bin`
(at 0x02000000). Code of the ROM from 0x20000 on also runs at 0x220000 on. A car's record is at g13.

One unit is a metre in both games, and the arcade's three courses lie at the same coordinates as CCE's versions of
them. The arcade ticks about 57.5 times a second, CCE's race 30, so counts of ticks are halved here and rates a tick doubled.
Along the course the arcade counts segments of 8 m. Across it, lanes of 3 m: a place is 0 to 0x700, 256 a
lane, and 896 is the middle.

## What the arcade does

| Code | What |
|---|---|
| 0x129EC | **Ranks.** Of the cars in race order, the 8 ahead of the player and the 8 behind get a rank, 8 for the nearest. Bits say who is within 32 m, who is just ahead (8 m), and which are the first two behind. With more than one machine linked it does nothing |
| 0x13CCC | **The lane a car wants.** Below 100 km/h, or farther than 32 m from the player, its racing line's. Near the player: the grid's slow cars (class 0) spread out over the road beside the player; a car just ahead that is faster goes round what is before it, a slower one keeps its lane; the first two behind pull two lanes to the side; the rest go round a slower car, or into a faster one's lane within 10 m, its slipstream |
| 0x13EB0 | **Going round a car.** Two lanes to its side, for a car within 20 m ahead and two lanes, until it is 6 m away |
| 0x112A8 | **Back to its line.** A lane chosen near the player holds for 224 ticks (0x146 of the car), about 4 seconds. Then the car goes back to its own racing line, one of 8 a course |
| 0x140F0 | **Changing lanes.** It speeds up and slows down sideways, at most 0.19 m a tick |
| 0x1140C | **Speed.** The path's speed at that point x the car's own in the grid / 334 km/h, and catch-up: about 1 km/h more for each segment the car is behind the player, less when ahead, inside limits, and up to 8 more or less by its place next to the player's |
| 0x113C8 | **When the catch-up counts.** It moves toward its aim by 0.16 km/h a tick. Only in a tick in which it's already there does the car look for a new aim, and in that tick the speed it wants has no catch-up at all. A car far behind or ahead, whose aim stays at the limit, runs at its path's speed: in our recorded races that's nearly half of the samples of cars more than 63 segments behind |
| 0x11A68 | **The engine.** What 0x1140C gives is only the speed a car wants. It gains the engine's pull at the speed it has, x the speed it wants / its top speed, less the drag; at 300 km/h that's 11 km/h a second. It brakes by at most 1.4 km/h a tick. So one tick without the catch-up costs a chasing car several ticks to gain back |
| 0x95A0, 0x8298 | **The catch-up's limits.** The arcade counts the cars in the player's view, up to 256 m ahead, and divides by 4 (Sea-Side: 2). 0 gives 63 segments either way, then 32, then 16 ahead and 8 behind, 8 and 2, 2 and 0, and from 5 on none. So a pack in view comes apart. The difficulty setting only picks the time limits |
| 0x15D64 | **Spins ahead.** With fewer than 12 cars in view (Sea-Side: 6), once a car's lap count passes 4 on the beginner course and 2 on the others, a class 0 car 8 to 88 m ahead of the player spins, at most one every 320 ticks. Seaside has two laps, so there it never happens |
| 0x15BE0 | **Off the road.** A car on grass at more than 100, 200 or 300 km/h by its class spins, and goes on 50 km/h slower than the player. One that meets ground of another kind, taken here for the walls, at more than 240 (class 0) or 310 km/h flips |
| 0x15508 | **Contacts.** Two cars that touch at a difference of 100 km/h (85 after the first lap) both spin; at 158 they flip. With the player 120 and 160 (155), counted along the way the player goes, and only when the player's own front hits (0x281 of a car is 3 for its front, 1 its rear, 0 and 2 its sides): a car that runs into the player only pushes. Nor does a car that is spinning already count, nor any for 224 ticks after the player's last spin or flip (0x501124) |
| 0x1442C, 0x1454C, 0x12878 | **Which cars touch.** Only the player, the 8 cars ahead of it on the course and the 5 behind, on whatever lap they are, however far off. Every other pair drives through each other. At most 1000 units of tests a tick, 150 or 300 a pair, the nearest to the player first |
| 0x15200, 0x15954 | **The shove.** End to end, the front car takes 0.8 of the difference in speed from the one behind it, 0.55 if it is spinning; side to side about 1 km/h. A car that was hit slides on for 24 ticks, x0.75 a tick, and leaves its lane for 16 |

Tables: the grid is at 0x0281E3D4, 48 bytes a car: path +32, speed +40 (km/h), class +44. Only four cars of Three Seven's 39
are class 0; CCE's own grid byte isn't the class. The path data is at
0x02000000 + the table at 0x4770: 8 paths a course, chosen by place, each point of 28 bytes with its place (x +0, z +8) and a speed (+12).

## What arcade_ai does

All of the table above, once a tick on the master CPU before CCE's code moves the cars. CCE's code still does the
rest: it follows its path, steers, moves the car across and works out the contact.

`tools/arcade_speeds.py` writes `src/race/ai/arcade_speeds.h` from the ROM: the speed at each point of CCE's paths, the
grid's speeds, classes and paths, and the eight racing lines (where two are the same line at another speed, once).
The lines and their speeds, 5 KB, are in the main program, `src/main/tables/racing_lines.s`: the race program has no room for them.

What differs from the arcade:

- **National Park and Desert City** aren't in the arcade. Their speeds are our test driver's laps, scaled (`SCALES`, `TOP`), and the field is the arcade's of Dinosaur Canyon, which has 19 cars too: each
  car's share of the path's speed, its class, the engine, the catch-up and the cars in view. Their lines lie 1 m apart, and cars far from the player pass through each other there (`touch_far` is the arcade's courses').
  The test driver goes into six corners at full speed, meets the wall on the way out and gets its speed back from 110 km/h, so there the cars brake before the
  corner instead, are slowest in the middle of it, at the arcade's speed for its radius, and speed up from there (`new_speeds` in the tool).
- **The racing lines' speeds** (`line_speeds`): each of the eight has its own along the lap, as in the arcade, kept at every second point of our path with the
  mean between. The outer lines are longer, so each has a share (`path_shares`) that makes a lap of it take as long as in the arcade. On Three Seven the share also has
  the 0.4 to 0.55% by which the arcade's cars took longer for a lap than ours at the same speeds: neither game's drive just the length of their path (`DRIVEN`). It isn't measured for the other two courses.
- **The start:** on Three Seven and Dinosaur Canyon each car stands where the arcade's is when the player gets to the start line, measured in the arcade's
  program in MAME; on Three Seven with the catch-up it has by then. CCE's front car started 95 m farther ahead there. Sea-Side has the arcade's places too, from its own measurement.
- **The catch-up's gaps and the engine** (`arcade_speed`) are the arcade's, two of its ticks in one of ours.
- **Seaside's road** isn't quite where CCE's is, so its lines are taken from the middle of the eight.
- **A lane near the player is clamped** to the width CCE's path gives: the narrowest of the next six points counts. The arcade clamps to its 8 lanes everywhere.
- **The difficulty:** the arcade's is a setting in its test menu (backup byte 0x1D00020, copied to 0x5FE59C) that changes the time limits only, not its cars. Ours has normal's time limit.
- **The view** is counted from the player's place and the way the car points, without the arcade's test for cells of the course hidden from there (0x17688; its table has any only on Sea-Side).
- **Contacts between two computer's cars** near the player (detail 3 and up, some 52 m) are CCE's, by their shapes. The other pairs of the arcade's 13 cars
  are `touch_far`'s, on the arcade's three courses: by their places along and across the path, with no test of shapes and no limit to the tests. Cars that are farther into each other along
  the course than across it are side by side and pass: the arcade changes only about 1 km/h there (0x14F14, 0x1535C).
- **Spins and flips** last as long as CCE's flips and turn the car round once, as CCE's spins do, but in about the arcade's time, and the car slides on at the arcade's loss of speed (`SLIDE_LOSS`, `SPIN_LOSS`):
  CCE's braked it down to a standstill.
- **Walls** are CCE's: a car that was hit and has a wheel in one. What the arcade's ground flag for it is hasn't been settled.
- **The player's car** drives as in CCE. How the arcade's differs hasn't been compared.

Two things of CCE's stand aside in these races: ai_car_far_step held a car far from the player at the course's speed, so one left
behind never caught up; and the CPUs drew every other car each. The slave now draws five in eight, and each CPU empties
its cache once for all the cars it drives, not before each (docs/cpu_trace.md).

It runs only in one player's race against the computer with Options > DIFFICULTY at ARCADE, the fourth value (SHARED_SKILL 3, which fits the save's
two bits). EASY, NORMAL and HARD have CCE's cars as they were. To the rest of the game ARCADE is normal: ai_cars_setup makes AI_LEVEL 1 of it
and race_records_setup takes normal's time; a win counts as one on normal, since only 2 counts as hard. Two players on one console have no computer's cars. In Link Battle
and XBAND each console works out every car by itself and nothing corrects a difference, and the arcade's own cars
don't do this when machines are linked either, so there the cars drive exactly as CCE's. The attract and the ending are CCE's too. One thing
is for every race with computer's cars, on every difficulty and linked: how a hit car is drawn (below).

Everything comes from the race's own state, so a replay goes as the race did. Checked on Three Seven on December 27, 2026, in Mednafen: a whole race of the test driver's, then the records' REPLAY?, had the player's car in the same place in all 4,455 ticks, and every car ended the race where it had.

It takes some 1.52 ms of the master CPU in a tick of 33.3 ms on Three Seven Speedway with its 39 cars, 0.78 on Dinosaur Canyon, 1.07 on Sea-Side, in Mednafen slowed to the Saturn; none of 4,200 ticks came late on the first two, none of 3,600 on Sea-Side.

## Hits staged on both, December 26, 2026

In MAME, a car put behind the player 130 and 200 km/h faster pushed the player forward and nothing spun, each time; the
player driven into a car that much slower spun both. Ours, a car put 6 m behind the player or 7 m ahead, on Three Seven's straights:

| | touched | the player spun or flipped |
|---|---|---|
| from behind, 130 to 200 km/h faster | 9 | 0 |
| the player into a car 130 km/h slower | 3 | 2 spins |
| 160 and 200 km/h slower | 4 | 3 flips |

The two that touched and didn't crash caught the car's side. Before that day's fix the speed alone decided, so a fast car from behind flipped the player.

## Contacts with the player, audited December 26, 2026

CCE's contact code was run on its own over 24,000 random placings of one to four cars around the player's, and
followed by a second of the game's own driving after 480 staged pile-ups on four courses. What it does to the
player's car, and what an Arcade race does instead (`arcade_player_contacts`, `arcade_hit`):

| CCE | the worst found, in one tick | in an Arcade race |
|---|---|---|
| A faster car that touches the player's side turns the player's car to its own heading at once, and with it the way it slides. Several can in one tick, and the last one counts | 124 degrees | A contact never turns the player's car. The arcade's (0x158CC) only moves it |
| Each car that is faster adds half of its lead in speed, or its side's | 125 km/h with one car, 166 with four | Only one contact of a tick counts, as in the arcade (0x5014EC), here the hardest, and at the arcade's strength: below |
| Each car's push is added to the others' | 1.1 m | At most 0.5 m from all of them together: half of two cars' overlap, as in the arcade |
| Height isn't looked at: a car on the other level of Desert City's crossing, 23.5 m away, hits the player | | Not touched when more than 3 m above or below |

No push went toward the car that was hit, and nothing overflowed or wrapped. Easy, normal, hard and linked races of CCE's own
cars keep CCE's contacts, faults included.

### As strong as the arcade's, December 28, 2026

Until then a hit was held to half the difference in speed, 30 km/h a tick, 0.25 m of push and no slide, all weaker than the
arcade. Alan wanted the freak results gone, not softer hits. Now a hit does what 0x15200 does: nose to tail
the two trade 0.8 of the difference at once (0.55 if the player spins) and slide apart by 0.75 a tick of the move before, 4
times the first in all; side to side 1 km/h an arcade tick, when they meet at 30 km/h or more. What the player's car
gains or loses, km/h, one car straight in line:

| | arcade | AI 12, first tick | AI 12, 10 ticks | now, first tick |
|---|---|---|---|---|
| Hit from behind by one 30 faster | 24 | 15 | 14 | 23 |
| 60 faster | 48 | 30 | 29 | 48 |
| 100 faster | 80 | 30 | 39 | 80 |
| Running into one 30 slower | -24 | -4 | -16 | -24 |
| 60 slower | -48 | -8 | -30 | -48 |
| 100 slower | -80 | -13 | -42 | -80 |

A difference of more than 160 km/h counts as 160, so at most 128 km/h changes hands: that limit is ours. It is met by a player who has
nearly stopped, after a wall say, and is run into at full speed. In 6,000 random placings of 1 and 4 cars, 240 pile-ups of a second each and 63 hits staged in
the running game no contact turned the player's car, and none of the pile-ups added up to more than the hardest hit in it.

### How a hit car is drawn, December 27, 2026

On a contact at the side CCE gives the computer's car the player's heading, and the car's next step gives it its own back.
With the player sliding sideways through Three Seven's turn 3 the drone snapped round by up to 90 degrees and back, tick
after tick, and on the banking it also tipped by up to 27 degrees, its pitch and roll being measured at the wrong heading. The
arcade turns a hit car by 0x40 a tick for 24 ticks, about 8 degrees, and lets it straighten up (0x15954).

It is now drawn that way (`lean_cars`, `unlean`). Only the drawing changes: the yaw, pitch and roll CCE left are put
back before the next step or contact reads them. Over 26 staged hits in Mednafen, the turns of more than 10 degrees in a
tick went from 70 to 0.

That was for Arcade races only. Since December 28, 2026, it is for every race with computer's cars: every difficulty, Link Battle
and XBAND, whose race is the same loop (not the attract, whose cars are placed). `unlean_cars` begins each step of the
computer's cars, for one player and for two, and puts all of them back. Linked consoles work out every car by themselves, so nothing may drive
differently for it:

- **The game's own code, run twice from the same memory,** as built and with `lean_cars` switched off, contacts staged every 25 ticks: after
  each step of the cars Work RAM from 0604F000 on is the same to the byte, but for the lean's own 16 bytes a car. One player's races on all four difficulties and a
  Link Battle's.
- **Two linked Mednafens** (docs/link_cable.md), three races of 1,200 ticks on Three Seven, one with the pads alone and two with 32 and 28 hits staged:
  both players' cars and all 8 of the computer's in the same place on both consoles in every tick.

- **The same linked race on AI 13's disc and on this one,** with the emulator timed like a Saturn: all cars in the same place in all 1,200 ticks,
  and no tick longer than two frames on either.

24 hits staged mid-drift in turn 3 on Normal: turns of more than 10 degrees in a tick went from 32 to 0, the largest from 109 degrees to 8.

XBAND itself can't be run here, there is no modem in the emulator.

## Corners of National Park and Desert City, December 27, 2026

The mean speed of the 19 cars in a whole race, km/h, by point of the path. Until that day the speeds were the test driver's as they were, wall and all.

| | 60 m before | in the middle | 100 m after |
|---|---|---|---|
| National Park's last hairpin (points 92, 99, 106) before | 318 | 321 | 197 |
| now | 280 | 166 | 199 |
| Desert City's hairpin at 97 (points 93, 98, 105) before | 213 | 222 | 141 |
| now | 166 | 114 | 143 |

Before, the cars were slowest after the corner: 175 km/h at National Park's point 108, where they now do 209. With the player moved along the path to finish
at 3:36.06, the first car took 3:37.5 on National Park before and 3:38.0 now; on Desert City 3:36.7 and 3:35.5, the player at 3:36.0.

## How fast the player passes the computer's cars, December 28, 2026

Whole races, the player moved along the path to a schedule. The speed over a car at the moment the player goes by it, km/h, from 10 s after the start, cars that crashed
left out; and how often a car goes by the player. National Park and Desert City have Dinosaur Canyon's field since that day; before, their cars had CCE's spread of speeds.

| | the player | the first computer's car | passed at, median | the player is passed |
|---|---|---|---|---|
| Three Seven, ARCADE | 2:23.0 | 2:23.0 | 24 | 0 |
| Dinosaur Canyon, ARCADE | 3:10.0 | 3:08.5 | 33 | 2 |
| Sea-Side, ARCADE | 3:26 and 3:34 | | 24 and 17 | 0 and 4 |
| National Park, ARCADE | 3:36.1 | 3:36.0 | 13 | 7 |
| | 3:39.0 | 3:38.9 | 11 | 2 |
| National Park, hard | 3:36.1 | 3:34.0 | 59 | 12 |
| Desert City, ARCADE | 3:28.0 | 3:28.5 | 11 | 0 |
| | 3:32.0 | 3:31.2 | 16 | 9 |
| Desert City, hard | 3:28.0 | 3:28.6 | 70 | 6 |

Hard's first car on Desert City came in at 3:18 to 3:20 in two other races: CCE's cars lose time only when the player is in their way.

## Dinosaur Canyon's leader against the arcade's, December 27, 2026

On the race's clock, whole races. Ours had the player moved along the path to a schedule, the arcade's was pushed to a speed.

| | the player | the first computer's car |
|---|---|---|
| arcade | 3:07.3 | 3:08.2 |
| | 3:10.8 | 3:08.8 |
| | 3:15.0 | 3:12.9 |
| ours | 3:08.7 | 3:10.9 |
| | 3:09.7 | 3:10.4 |
| | 3:11.3 | 3:09.7 |
| | 3:13.7 | 3:12.0 |

## Races of the test driver, December 25, 2026

About 2.5 minutes each, in Mednafen, one race each, at what is now ARCADE, before the two changes to the CPUs' work:

| | spins | flips | cars within 32 m, mean |
|---|---|---|---|
| Three Seven | 1 | 1 | 5.4 |
| Dinosaur Canyon | 4 | 4 | 1.5 |
| Seaside | 0 | 1 | 0.5 |
| National Park | 8 | 7 | 1.0 |
| Desert City | 1 | 0 | 2.4 |

The arcade program itself hasn't been run to count its own.


## Bumps and the winner's time, December 27, 2026

Three Seven, the player held at a speed on the straights and in the last turn, the first computer's car's time on the race's clock.
The cars chase a quicker player harder, so races are compared by the player's own time. At the same speeds ours loses less time in traffic and comes in sooner:

| the player's time | the first computer's car, arcade | ours |
|---|---|---|
| 2:19.7 to 2:21.2 | no race | 2:21.9 to 2:23.2, five races |
| 2:21.7 to 2:23.3 | 2:22.7, 2:22.9, 2:22.4, 2:23.2, 2:24.1 | 2:22.9, 2:23.5, 2:22.9, 2:23.4 |
| 2:25.4 to 2:27.6 | 2:24.6, 2:25.4, 2:24.4, 2:24.3, 2:25.1 | 2:23.7 |

Losses of over 10 km/h at once, a car-minute:

| | arcade | ours |
|---|---|---|
| Three Seven Speedway | 1.10 to 1.83 | 0.81 to 2.44, on average 1.52 in ten races |
| Dinosaur Canyon | 0.55 to 0.88 | 0.42 |
| Sea-Side Street Galaxy | 0.29 to 0.41 | 0.44 |

## The field over a race, against the arcade

Measured on the arcade itself: `tools/arcade_race.lua` drives its Three Seven in MAME and logs every car (2026-12-25). Metres, our test driver in both; `cars together` is the most cars within 100 m of one of them.

| | first to middle, 15 s | 60 s | 120 s | cars together, 60 to 140 s |
|---|---|---|---|---|
| arcade, three races | 320 | 344 to 416 | 488 to 632 | 8 to 16 |
| ours | 288 | 372 | 468 | 8 to 12 |
| ours before (71f3787) | 240 | 84 | 60 | 25 to 29 |

Two things did it: the limits by cars in view, where ours went by the level, and a speed for each racing line, where ours had the mean of the eight. CCE's own cars have no catch-up: one speed a course and level, so its field only drifts apart.
