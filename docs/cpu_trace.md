# Where the two CPUs' time goes

Two tools, both in Mednafen, both on a race driven from the pad along a racing line (tools/cpu_med.py):

- **tools/cpu_trace.py**, on a trace disc: every stage of every tick over whole laps, on both CPUs. For which ticks are
  slow, what in them grew, and who waits for whom.
- **tools/cpu_prof.py**, on any disc: every routine of a few chosen ticks, from a trace of every instruction. For what
  a stage's time is spent on.

Mednafen is Tomb Raider's build (build/mednafen_sat2.exe, or CPU_MED_EXE) with both CPUs slowed to what that project
measured on its Saturn. That was for its own game: a change's size can be trusted more than a total, and the Saturn
has the last word.

The .exe isn't in git. It is a copy of `mednafen_sat/mednafen_sat2.exe` in the Tomb Raider project's folder. To build it
again: the fork of tools/mednafen at commit c1f9f0a, branch `sat-cost`, which is only in that project's repository, by
its BUILD_WINDOWS.md (WSL; `cat build_with_gcc494.sh | tr -d '\r' | bash`). The result is src/mednafen.exe.

## The trace disc

```
make disc TRACE=1
.venv/Scripts/python.exe tools/cpu_trace.py run build/disc_trace/cce.cue NAME --course t7 --ticks 1300
.venv/Scripts/python.exe tools/cpu_trace.py show build/cpu_trace/NAME.json
.venv/Scripts/python.exe tools/cpu_trace.py line build/cpu_trace/NAME.json 84 87
.venv/Scripts/python.exe tools/cpu_trace.py compare build/cpu_trace/A.json build/cpu_trace/B.json
```

A run is 1,300 ticks (two laps of Three Seven), some 6 minutes, 0.6 MB kept. Courses: t7, dino, sea, np, desert.

No code of the game moves. The stages (tools/cpu_trace_stages.txt) are routines called through a constant, and the build
points those constants at small doors in the crash screen's place, so a trace disc has no crash screen
(src/trace/trace.s, tools/cpu_trace_build.py). Each door writes the CPU's own timer to a ring in low work RAM that a race
leaves free, as the routine starts and as it returns. To add a stage, add its label to the list; a routine only reached by
bsr can't be one, and the build says so.

The trace costs the master about 0.6 ms a tick (tick 4 of the race on Three Seven, against cpu_prof on the plain disc).
`run --bare` drives the same race with nothing stamped, on any disc, and lists its late ticks.

In the report: *master done after* is from the tick's start to the frame's end, and must be under 30.95 ms or the
tick takes three fields. *Last tick's job till* is how long the slave was still at a job of the tick before.

## Three Seven Speedway before ai_early (2026-12-25)

Two laps from the rolling start at the back of the pack, Arcade, automatic, 1,299 ticks, race-source af8eb72, Mednafen
as above. Ms a tick:

| | mean | median | 99% | most |
|---|---|---|---|---|
| master, work | 25.5 | 25.5 | 28.9 | 29.7 |
| master done after (work and its waits for the slave) | 25.7 | 25.6 | 31.5 | 35.9 |
| slave, work | 20.0 | 19.7 | 27.0 | 29.1 |
| slave idle before the master is done | 8.7 | 8.6 | 12.9 | 13.6 |

16 ticks were late, nearly all at one place, points 348 to 361 of the racing line's 614, on each of the three laps, where every
other tick is late with cars close by; two came just after the start. An untouched disc on the same drive had 11 (the
trace's own 0.6 ms makes the difference), 7 of them in that place on the first lap.

Every late tick is the same story (`line ... 84 87` shows it). ai_cars_slave, the computer's cars' driving, is the slave's
last job: it starts after the master's own share, some 29 ms into a heavy tick, takes 4.5 ms and more, and is still running when
the next tick starts. The master stands 1.6 to 3.4 ms at that tick's first hand-over, and misses the deadline. In the same ticks
the slave stands idle for 7.5 to 12 ms, nearly all of it before the course is drawn: until the first
job, and while the master draws the player's car and its share of the others.

Largest stages, ms a tick: the course 13.6 on the master and 12.9 on the slave; the player's car drawn 2.3; the computer's
cars drawn 1.4 and 1.3; their driving 1.9 and 4.5; linking the list 1.2 and 1.2; contacts 1.3; the player's
driving 1.2.

Dinosaur Canyon and Desert City, 1,300 ticks each, had no late tick. Desert City came near, 30.7 ms of the master's work at most.

## The computer's cars while the slave draws

At the end of the course the master waited for the slave's last sectors, up to 2.5 ms, and only later prepared the
computer's cars and gave the slave its share. In one-player races it now goes on: the HUD, the preparation and
its own computer's cars for as long as the slave draws (src/race/ai/ai_early.s). The slave gets its cars earlier and is
done with them sooner. The same drives, Three Seven, 1,300 ticks, Mednafen:

| | before | now |
|---|---|---|
| late, nothing stamped | 11 | 2 |
| late, on the trace disc | 16 | 9 |
| master, work, mean and most | 25.5, 29.7 | 25.5, 29.7 |
| master done after, mean and 99% | 25.7, 31.5 | 25.3, 30.6 |

No work went away; the master waits less. The Saturn hasn't run it yet.

## The arcade AI's disc

The arcade-ai branch at e76b579 on its own disc of that day (disc_ai2), the same drives:

| | today | arcade AI |
|---|---|---|
| Three Seven, late of 1,300, nothing stamped | 11 | 23 |
| the computer's cars' driving, master | 1.89 | 2.32 |
| the same, slave | 4.53 | 4.80 |
| master done after, mean | 25.7 | 26.2 |

The cars drive differently, so the two races aren't the same race: one run each says which way it goes, not how far.

## The slave's interrupts

While the slave's interrupts were on, VDP2's blanks reached it as levels, for as long as each lasts. The handler is the BIOS's and
only returns, so the slave took the same interrupt again after every instruction or two. Work that ran into a vertical blank nearly
stood still there. When the computer's cars were being stepped at that moment, their job took up to 7.3 ms instead of 3.8 and ran into
the next tick, and the master waited for it: runs of late ticks. slave_loop now masks them. Nothing on the slave waits for one.

Arcade AI (8022517) at ARCADE, traced, without and with that:

| | late | slave, work, mean | master, work, mean | master done after, most |
|---|---|---|---|---|
| Desert City, 1,999 ticks, from place 8 | 10, 0 | 13.78, 9.58 | 21.29, 20.44 | 32.19, 28.38 |
| Three Seven, 2,599 ticks, from place 10 | 1, 0 | 18.06, 12.25 | 23.80, 22.95 | 31.07, 27.26 |
| Three Seven, 4,599 ticks, from place 5 | 10, 0 | 17.74, 11.77 | 23.78, 22.57 | 31.61, 28.03 |

All in Mednafen. The Saturn very likely lost the same time: in the replay disc's races (docs/replay.md), run with the interrupts on,
its slave's work was within 1% of Mednafen's, 20.02 ms against 19.82, where without that loss it would have been about a third
less. The Saturn hasn't run it with them off.

The cars do the same: tools/same_race.py --slow 100 100 --end, 2,000 ticks of Three Seven and 1,500 of Desert City at ARCADE, 1,000
of Three Seven at NORMAL.

## The slow place on Dinosaur Canyon, before the cut ground

Near x 44, z -485 (racing line points 1107 to 1127) 6 ticks in a row were late, 14 with the arcade AI (1,500 ticks, traced). It was
the player's own car: player_car_tick went from 1.4 ms to between 8 and 17. cpu_prof on the untouched disc at tick 1393: 13.8 ms in
ground_find_in_list, which tried a map square's pieces of ground one by one: four times for the corners (corner_contact), four
for the wheels (car_on_ground), once for the road's direction, 1.5 ms each. The arcade AI added
about 1.5 ms to those ticks, mostly the cars drawn close by (1.1) and their driving (0.3).

## The ground search

That square lists 221 pieces. tools/ground_split.py now cuts crowded squares into quarters as the disc is built, and
src/race/course/ground_find_near.s searches only the quarter the point is in: at most 28 pieces on Dinosaur Canyon. It leaves a
piece at the first edge that rules it out. The piece found is the same one (docs/driving_proof.md). The files keep their sizes,
but for National Park's and Desert City's, which grow to 254 KB, no more than Dinosaur Canyon's. They are read into the same
place, and only the end of the largest matters there (docs/ram_map.md).

The same drive, 1,500 ticks, traced, with this and the computer's cars while the slave draws:

| | before | now |
|---|---|---|
| late | 6 | 0 |
| player_car_tick at the slow place, ticks 1391 to 1396 | 13.4 to 16.9 | 1.1 to 1.2 |
| player_car_tick, mean of the lap | 1.64 | 1.05 |
| master, work, mean and most | 23.3, 35.2 | 22.9, 29.3 |

With nothing stamped: Dinosaur Canyon 0 late of 1,500, Three Seven 2 of 1,300. The Saturn hasn't run it yet.
