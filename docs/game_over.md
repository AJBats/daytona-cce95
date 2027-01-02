# The GAME OVER letters

Built 2026-12-28, src/race/hud/game_over_letters.c, in place of CCE's swinging letters. The jingle is 95's track 18,
"G,A,M,E,O,V,E,R", on CD track 20 in Lack of Speed's place. Since 2027-01-01 they move as the arcade's.

Alan on the first version (test disc AI 15, a Saturn, 2026-12-28): "i think it looks good but its not quite right yet, also the
timing is a little off", "there is a long delay before the game over jingle starts", and "as the jingle says each letter each
letter should land in its spot". Below is what 95 does, measured in Mednafen from its pictures and its sound.

## When things come

Seconds from the finish line, 95 from its state 20 and ours in 8th, on Three Seven:

| | 95 | ours, first version | ours |
|---|---|---|---|
| the goal's jingle is cut, or has died away | 5.1 | 7.5 | 6.3 |
| RESULTS on the screen | 7.1 | 9.3, silent | 7.6 |
| "You placed" | 7.2 | 11.0 | 7.6 |
| the jingle | 10.7 | 11.5, over the place | 10.9 |

When time runs out 95 goes from state 17 to 24, and all from RESULTS on is the same.

- **The delay** was the drive. With RESULTS already up it read GOAL.SND, 471,978 bytes: the words for all forty places. Then it went
  to the jingle. Now each place has its file, 34 to 50 KB (the first three 100 KB, with the ending's two lines), G01.SND to G40.SND,
  made by tools/place_voices.py. They are 1.8 MB together, 12 seconds of the disc.
- results_sounds reads it before RESULTS shows, then sends the drive to the jingle, where it waits while the announcer talks. The
  jingle is asked for at tick 84 of the results (30 a second), so a slow drive has 3 seconds to get there.
- The results follow when GOAL leaves the screen (90 ticks in bgm_tables.s, where CCE had 150), as in 95. The word of the place
  comes 1.7 s after "You placed", as in 95; CCE had 1.3.

## The dance

It is the arcade's, by its own rule. Alan, 2027-01-01, on the version that copied 95's: "i think ours our behind, and i think DUSA 95's
are behind too, so basing them on that is whats burning us", "Letter seems to *arrive* on the the beat, not appear on the beat like
we have it." Both are so. Measured in MAME (`daytona`, Revision A, time run out and a finish) and in Mednafen:

| | arcade | 95, and ours until then |
|---|---|---|
| the G is seen first | 0.10 s before the first beat | 0.42 s after it |
| sung as it lands | "G" | "A" |
| how it comes | slowing down over 0.4 s, from 1.6 times its size | in its place within 0.1 s, still large |

The arcade's code is at 00223EC8 to 00224200 (tools/i960dis.py). 57.5 times a second each letter goes an eighth of the way to its
target and a quarter of the way to its angles. Targets by step, and tools/game_over_letters.py checks ours against the ROM's:

| Step | Time ran out | The race is done |
|---|---|---|
| 27n | letter n sets off for its place, from the middle | for the place across, and mirrored |
| 215 + 15n | it turns, each to an angle of its own | it crosses to its own place, and turns the right way round |
| 337, 362, 387 | all spin round their upright middle: on edge, mirrored, on edge | they change places in threes and twos, turned |
| 412 | all upright | all in their places |

- **The beat.** The arcade's is 0.4805 s, and its first comes 0.155 s after the jingle is asked for. Ours, 95's recording, has one every
  0.4915 s, and its first is the start of the track. So STEP_AT makes the steps by that much slower, and every one falls on the
  same place in the song as in the arcade. Letters set off 0.10 s before their beat, the last 0.18 s, and have some 8 of 320 dots
  left to go on it. Measured in Mednafen, in both dances: each is first seen 0.10 to 0.19 s before its beat, within 0.02 s of
  where the arcade's is. The same when the jingle is asked for 2.3 s early.
- **The clock** is the drive's place on the disc, each tick. The G sets off before there is music, so the jingle is started 30
  sectors before the track, in the silence between the tracks (LEAD). It sounds when it did before.
- With no music (the CD's off, or the drive doesn't answer for 2 s) they dance by the race's ticks, the G some 1.7 s later than with music.

The pictures of the letters and their place on the screen are CCE's, as RESULTS over them is. 95's dance, which ours was until
2027-01-01, is in the history: 20 steps a second, letter n in its place at step 10n + 3, on beat n + 1.
