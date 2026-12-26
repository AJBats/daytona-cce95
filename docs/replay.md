# The replay disc: races that drive themselves, timed

```
make disc REPLAY=1                                                      build/disc_replay
.venv/Scripts/python.exe tools/replay_run.py run build/disc_replay/cce.cue NAME
.venv/Scripts/python.exe tools/replay_run.py same build/scratch/replay/A.json build/scratch/replay/B.json
```

For timing a real Saturn with nobody at the pad. From boot it races four recorded races, then shows how long both CPUs
took, as two pages in turn, to photograph. No menu, no cart, and the save is neither read nor written.

| race | program |
|---|---|
| Three Seven Speedway, 1,300 ticks | without the CPU speedups, then with them |
| Dinosaur Canyon, 1,500 ticks | without, then with |

## What the pages say

Page 1, in ms a tick of 33.4 ms:

| line | |
|---|---|
| TICKS, LATE | ticks timed, and how many took more than two fields |
| MAIN WORK, MAIN MOST | the master's work without its waits for the slave: the mean, the most |
| DONE AFTER, 1 IN 100, DONE MOST | when the master was done, waits included: the mean, what one tick in a hundred passes, the most |
| WAITS | the master waiting for the slave |
| 2ND WORK | the slave's work |
| MY CAR, COURSE MAIN | of the master's work: the player's car, its share of the course |
| COURSE 2ND, CARS 2ND | of the slave's: its share of the course, the computer's cars |
| CARS END AT | a sum over where every car is at the end |

CARS END AT has to be the same for both programs on a course and the same as in Mednafen: only then was it the same race.
TICKS 9999 says that the stamps ran out of room. Page 2 lists the first 14 late ticks.

## How it works

- src/replay/replay.c, 8 KB at 06019000, which no program uses. It answers for next_program, puts the buttons into what the
  console's controller chip reported, and works the times out once a race is over.
- The buttons go by the game's ticks since the race began, not by time, so a late tick doesn't shift them
  (src/replay/<course>.txt, recorded by `replay_run.py record`).
- The stamps are the trace disc's (docs/cpu_trace.md) with fewer stages (src/replay/stages.txt), and go into low work RAM behind
  the ground. They cost the CPUs time too, the same for both programs.
- The program without the speedups is RACB.BIN, with files of its own where they differ. SCREEN.BIN's block calls into the
  race program it was made for, so the block of the race before is unmarked before the next.

## The program without the speedups

tools/replay_build.py takes it from build/race_old: race.elf, and the disc's files in files/. To make it again: the source of
commit 873e2f5 built by its own tools/build_race.py into build/race_old/race.bin, then `make disc RACE=build/race_old/race.bin`,
the files of build/cce_files_race copied to build/race_old/files, and build/ground's six uncut files over its CS*_COL.BIN.

## The disc is nearly full of files

The limit is ours, not the disc's or the console's. The file library copies the folder DAYTONA into a table in RAM
(DISC_DIRECTORY, 002FE800 to the end of work RAM low): 256 entries of 24 bytes, set in src/main/load/init_files.s. It holds 254:
the folder's own two, 112 of the cars (PLCAR 56, HOOD 32, EMCAR 8, two .BIN for each of the eight cars), 73 of the courses
(CS, COURSE, OTLINE, START), 21 of MES, and 46 programs, menu pages, sounds and others. A file past 256 isn't found, and the game goes back to the console's menu. This disc leaves out the cars PLCAR55
to PLCAR58, which nobody drives in it.

Read in the source, not tried: the library takes the count from init_files (gfs_directory_record) and has no 256 of its own.
The 4.1 KB before the table (002FD732 to 002FE7BF) are free, so a table from 002FD780 would hold 432. In its way are the
save's 64 bytes at 002FE7C0 (SHARED_STEERING, SHARED_EDIT_LAYOUTS), which move, and the start's clearing of 002FC000 to
002FE7FF, which has to end before the table.

## In Mednafen, 2026-12-25

Two runs, with the CPUs at the Saturn's calibrated speed (1350 1380) and faster (700 700). Every race ended the same in both runs
and with both programs: B154878A on Three Seven, 13C975EE on Dinosaur Canyon. At the calibrated speed, ms a tick:

| | Three Seven, without | with | Dinosaur, without | with |
|---|---|---|---|---|
| late ticks | 14 of 1,299 | 3 | 7 of 1,499 | 0 |
| master's work, mean | 24.64 | 24.24 | 22.53 | 21.97 |
| master's work, most | 28.67 | 28.54 | 34.35 | 28.40 |
| master done, 1 in 100 | 30.89 | 29.14 | 28.96 | 28.29 |
| master's waits for the slave | 0.89 | 0.51 | 0.53 | 0.54 |
| slave's work | 19.82 | 19.49 | 16.14 | 15.99 |

They agree with tools/cpu_trace.py's on Dinosaur Canyon to 0.04 ms for a stage.

## On the Saturn, 2026-12-25

One run of tools/replay_hw.py, 0108878, nobody at the console. Every race ended as in Mednafen (CARS END AT 4878A and 975EE).

| | Three Seven, without | with | Dinosaur, without | with |
|---|---|---|---|---|
| late ticks | 13 of 1,299 | 3 | 6 of 1,499 | 0 |
| master's work, mean | 24.30 | 23.95 | 22.17 | 21.67 |
| master's work, most | 28.25 | 28.12 | 33.44 | 27.89 |
| master done, mean | 25.32 | 24.58 | 22.79 | 22.30 |
| master done, 1 in 100 | 30.92 | 28.80 | 28.51 | 27.80 |
| master done, most | 35.57 | 34.17 | 35.59 | 28.23 |
| master's waits for the slave | 1.02 | 0.62 | 0.62 | 0.63 |
| slave's work | 20.02 | 19.71 | 16.13 | 15.97 |

The means of work are within 2% of Mednafen's at 1350 1380. Late on Three Seven with the speedups: ticks 31, 82 and 87.

The results screen rolled up the picture, a different way in every shot, though each was readable. Whether the races rolled too
isn't known: no picture of one was kept. src/crash.c sets the screen up the same way.
