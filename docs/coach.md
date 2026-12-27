# The race coach and announcer: DUSA's

Ultimate has the voices of the first Daytona USA on the Saturn (DUSA), and he speaks when he did there. CCE's coach has
fewer lines and fewer moments: a slide, a car near after an overtaking, a spin-out or a flip over, and the laps.

- `tools/coach_convert.py` puts 34 of DUSA's recordings and 25 songs in CCE's nine race sound files, in place of CCE's. The
  files keep their sizes. `tools/engine_convert.py` calls it.
- `src/race/sound/coach.c` decides what he says and when. `tools/build_race.py` compiles it to `build/race/coach.s`.
- In two-player, and at the laps and checkpoints of National Park and Desert City, CCE's own moments stay, with DUSA's
  voices.

## The songs of sequence bank 1

The numbers are CCE's where it has the line. Songs 0-17 and 24 play on control 6, 18-21 on 5 and 22-23 on 7. A line for control 6
or 7 is left out while either still speaks (`src/main/sound/play_sound.s`).

| song | line | when |
|---|---|---|
| 0 | Hey! You're off the track | Dinosaur Canyon, over the edge at sectors 117-118 |
| 1 | Seven laps to go. Hang in there | Three Seven, checkpoint 1 |
| 2 | Five laps to go | Three Seven, checkpoint 3 |
| 3 | Guard that rear bumper | a car close behind is 40 km/h faster or more |
| 4 | Are you all right? | a flip is over |
| 5 | Turn around, you're going the wrong way | the wrong way sign starts, and every 3.2 s |
| 6 | Try to go easy on the car | after hitting a wall |
| 7 | Nice recovery | a spin-out is over, above 180 km/h |
| 8 | Great driving | Three Seven, checkpoint 5; Seaside, sectors 63 and 110 at 240 km/h or more |
| 9 | Careful, you'll melt the tires | sliding at 200 km/h or more at one of the course's corners |
| 10 | Check your position | 10 s left on the clock |
| 11 | Look out behind you | a car close behind is faster, by less than 40 km/h |
| 12 | You're looking good | a sector a course, on every other lap, if nothing is wrong; Seaside, checkpoint 8 |
| 13 | You can take him | two cars close ahead, and the player no slower than the second |
| 14 | Great! Your time has been extended | Three Seven, checkpoints 2, 4, 6; Dinosaur Canyon, 1 and 3 |
| 15 | Terrific! Another time extension | Dinosaur Canyon, checkpoint 6 |
| 16 | And they're underway | a second after GO |
| 17 | The white flag is out. This is the final lap | the checkpoint that starts the last lap |
| 18-21 | One, Two, Three, Go! | the start |
| 22, 23 | Time extension | each checkpoint, 22 in the first half of the race and 23 in the second |
| 24 | Better keep an eye on your time | 6 s left on the clock |

The checkpoints are counted over the last 8, 4 and 2 laps of the three courses, so a longer race ends as a short one does.
What he adds comes a second after the announcer's "Time extension".

## How he sounds

As in DUSA, by recordings of all 25 lines from both games in Mednafen and the sound chip's slots while they play. The samples
are DUSA's byte for byte.

| | DUSA | here |
|---|---|---|
| speed: coach, announcer | FNS 303, 589 at octave -3 (7,144 and 8,684 Hz) | 302, 589 |
| the coach's effect | a faint reverb: 42 dB under him, gone in about 0.4 s | the same, within 2 dB |
| the coach's side | right, 4.6 dB over the left | right, 6 dB (a slot's pan has steps of 3 dB) |
| a step of a line's sequence | 1.134 ms | the same |
| the repeats, under the line | 2.6, 4.1 and 11.6 dB | 3, 4.5 and 12 dB |
| over engine and music at the start | -2.7 dB, coach and announcer | -0.8 and -1.3 dB |

CCE sends its own coach through input 6 of its DSP program, a radio: it boosts and clips him eleven times over and plays that
louder than the clean voice. `tools/coach_reverb.py` puts DUSA's reverb in that radio's place, in the effect program's free steps
and 8 KB of its ring buffer that the tunnel echo doesn't use, so it takes no sound memory. No other sound is sent there.
Its two delay lines are a sixth shorter than DUSA's, which wouldn't fit, with the filter set for the same decay. A program change in a song undoes its pan, so the pan comes after it.

## DUSA's code

In APROG.BIN, loaded at 06003000. It counts 20 ticks a second, the race here 30, so its counts are times 1.5 in coach.c.
After a line he keeps quiet about the driving for 60 of DUSA's ticks.

- 0602F99C: each tick, the lines about the driving, in the order of `coach_step`. Its places are course blocks; `PLACES` has
  them as this game's sectors.
- 0600D50C: marks the cars near the player, ahead and behind, for the lines about other cars.

## Where it differs from DUSA, on purpose

- **"Look out behind you" and "Guard that rear bumper".** By its code DUSA never says them: it asks for two marks of
  nearness at once, and a car only ever gets one (0600D50C). Here they come when a car behind is near,
  at most every 30 seconds.
- **Seaside's silence.** There DUSA keeps the 60 seconds of quiet after "Time extension" to the end. Here it is 5 seconds, as
  on the other two courses.
- **A flip, a wall or a spin-out isn't passed over.** DUSA drops what happens while he keeps quiet, and speaks of the cars
  around first. Here the line about a mishap waits until he may speak, and comes before the others.
- **He finishes his sentence.** A lap call or "Check your position" waits for the line he is on instead of being lost.
- **"Better keep an eye on your time"** is on DUSA's disc, but nothing in its code was found to play it. The arcade says it
  when its clock is at 6 seconds (0x4108; at 10 it says "Check your position"), so here it comes then.
- **Not in the game:** the line of DUSA's secret mode.
- **"Two laps to go"** is CCE's; DUSA has no such recording.

## What it costs

1,152 bytes of the race program, none of the variables' room (COACH is the end of the unused SLAVE_MODEL_JOBS). coach_step
takes 0.06% of a 30 Hz frame on average and 0.3% at worst (the timer at phi/128: 4.6 and 24 of about 7,480; Mednafen, Three
Seven's first three laps and Desert City). Not measured on a Saturn.
