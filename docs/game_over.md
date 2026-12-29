# 95's GAME OVER letters

Built 2026-12-28, src/race/hud/game_over_letters.c, in place of CCE's swinging letters. The jingle is 95's track 18,
"G,A,M,E,O,V,E,R", on CD track 20 in Lack of Speed's place. Addresses are 95's (APROG.BIN at 06003000) unless said.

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
  jingle is asked for at tick 96 of the results (30 a second), so a slow drive has 3 seconds to get there.
- The results follow when GOAL leaves the screen (90 ticks in bgm_tables.s, where CCE had 150), as in 95. The word of the place
  comes 1.7 s after "You placed", as in 95; CCE had 1.3.

## The dance

95 keeps the corners of its eight pictures at 06085490, 24 bytes a letter, x and y from +8, and moves them 20 times a
second. tools/game_over_letters.py records them from 95 and writes the tables (game_over_letters_data.h, about 700 bytes);
it checks that they give back every corner of the 165 ticks. A second recording, from the attract instead of a race,
gave the same tables.

| Tick (20 a second) | What |
|---|---|
| 10n | letter n comes: a point at the edge, far too large, then in its place at 10n + 3, settling for 12 more |
| 77 + 5n | it turns, each letter to an angle of its own, the last one mirrored |
| 118 to 150 | all spin together round their upright middle, twice, to rest |
| 165 | 95 takes them away with the end of the song; ours stay until the screen fades |

That is the dance when time runs out. **When the race is done 95 has another one** (it tests bit 0 of 0607EBF4, which it sets once the
laps are done):

| Tick | What |
|---|---|
| 10n | letter n comes, from the other side and as in a mirror, to the place across: the word reads from the right |
| 77 + 5n | it turns the right way round and crosses to its own place, in 9 ticks |
| 116 to 151 | they spin in groups and change places, twice, to rest |

Ours asks laps_done which one it is. The first version, on AI 15, had only the dance for time running out. A button pressed in 95 while
its letters come does something of its own (06014D46); ours leaves the buttons as CCE has them, and the two aren't compared.

**Each letter lands on a beat.** The jingle has a beat every 0.4987 s, and letter n is in its place on beat n + 1: G 0.5 s after the
music starts, R after 4.0 s. 95 is within a frame of it (its ten ticks are 0.501 s, so it falls behind by 1.1 frames over the eight).
Ours is within 1.5 frames in three runs, one of them with the drive left at track 2, so that the jingle came 23 frames later. Not yet
measured on a Saturn.

A drive takes its own time to start a track, so the CD block's place in the track is the clock, each tick. The track's start is from
the disc's table of contents. With no music (the CD's off, or the drive doesn't answer for 2 s) they dance by the race's ticks.

The pictures of the letters and their place on the screen are CCE's, as RESULTS over them is; 95 has its own, thinner and yellow.
