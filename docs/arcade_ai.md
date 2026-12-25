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
| 0x140F0 | **Changing lanes.** It speeds up and slows down sideways, at most 0.19 m a tick |
| 0x1140C | **Catch-up.** About 1 km/h more for each segment the car is behind the player, less when ahead, inside limits by difficulty (from 63 down to 2 or 0), and up to 8 more or less by its place next to the player's |
| 0x15D64 | **Spins ahead.** On the three easier difficulties, from the second lap (the fourth on the beginner course), a class 0 car 8 to 88 m ahead of the player spins, at most one every 320 ticks |
| 0x15508 | **Contacts.** Two cars that touch at a difference of 100 km/h (85 after the first lap) both spin; at 158 they flip |

Tables: the grid's classes are in the grid (byte 3 of 6 a car), the same bytes in CCE's. The path data is at
0x02000000 + the table at 0x4770: 8 paths a course, chosen by place, each point with a lane and a speed.

## What arcade_ai does

The ranks, the lanes, going round, the catch-up, the spins ahead and the contacts, once a tick on the master CPU
before CCE's code moves the cars. CCE's code still does the rest: it follows its path, steers, changes the lane and
works out the contact.

What differs from the arcade:

- **The lane away from the player** is CCE's, not the arcade's racing lines, which exist for three of the five courses only.
- **Lanes are clamped** to the width CCE's path gives each point: some places are only 2 m to each side. The narrowest of the next six points counts.
- **A lane change** takes the time CCE's `ai_lane_change_start` gives it.
- **The difficulties:** CCE's three are the arcade's 1, 2 and 3 for the catch-up. The slow cars spin on the first two.
- **Contacts between two computer's cars** count within 52 m of the player, CCE's own limit. The player's contacts are CCE's.

It runs only in one player's race against the computer. Two players on one console have no computer's cars. In Link Battle
and XBAND each console works out every car by itself and nothing corrects a difference, and the arcade's own cars
don't do this when machines are linked either, so there the cars stay exactly CCE's. The attract and the ending are CCE's too.

Everything comes from the race's own state, so a replay should go as the race did. That hasn't been checked yet.

It takes 0.15 to 0.33 ms of the master CPU a tick of 33.3 ms, in Mednafen: 0.33 on Three Seven Speedway with its 39 cars, 0.19 on
Seaside Street Galaxy, 0.15 on Dinosaur Canyon. CCE's own step for the cars takes 1.3, 0.9 and 0.5 ms there.
