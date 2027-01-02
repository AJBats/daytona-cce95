# The race coach and announcer: DUSA's or CCE's

Ultimate has the voices of the first Daytona USA on the Saturn (DUSA). He speaks when he did there, and of walls, touches from
behind and the wrong way when the arcade's coach does (docs/arcade_coach.md). CCE's own coach is a
setting away, with his own lines and moments (below). DUSA's is the default.

- `tools/coach_convert.py` puts 34 of DUSA's recordings and 26 songs in CCE's nine race sound files, in place of CCE's. The
  files keep their sizes. `tools/engine_convert.py` calls it, and first writes each file with CCE's coach beside it, as .CCE.
- `src/race/sound/coach.c` decides what he says and when. `tools/build_race.py` compiles it to `build/race/coach.s`.
- **National Park and Desert City** aren't in DUSA. Their places and checkpoints are ours, in the manner of its three courses.
- **Two players on one console:** one coach, who follows both cars and speaks of what comes first. There is no clock, so the lap
  calls come at the line, brought by the first of the two.
- **Two consoles linked:** each has the coach of its own player, and may have another than the other console.
- **Time attack:** the lap calls at the line, and the lines about the driving.

## CCE's coach

`SHARED_COACH` (src/shared.s, in the save's extra part) is 0 for DUSA's coach and 1 for CCE's.

- `src/main/sound/load_sounds.s` loads the race's sound file by it: DAYTONA.SND or DAYTONA.CCE, and so for the nine files. Both
  have DUSA's engine and tyres; the .CCE ones keep CCE's voices, songs and radio effect. They take 4.3 MB, 28 seconds of disc.
- With CCE's coach, `coach.c` leaves DUSA's moments out, and his own come as in CCE: "And they're underway" at once at GO, the time extensions
  (coach_time), the laps (coach_lap), "Check your position" at 10 s (coach_says), "You can take him" (coach_near), and from the
  cars' steps a slide, a corner taken well, a spin-out and a flip (car_sound). There he says each line from 16 on once a race
  in split-screen, as in CCE.
- The race reads the setting all along, but only the Options can change it, so a race keeps the coach it was loaded with.

The two are never mixed: with DUSA's he has no line of CCE's, with CCE's none of DUSA's or the arcade's.

## The arcade's own lines

Only on a disc built with the player's arcade ROM (docs/options.md), and only for DUSA's coach, in a race of one player. He says
each when the arcade does, by its code (docs/arcade_coach.md). Most belong to a place on some of the laps (`ARCADE_PLACES` in
`coach.c`), and the arcade asks once, as the player comes there: a line is lost if he is speaking.

| line | when |
|---|---|
| This is your crew chief. You're in a rolling start. Good luck! | before the race of Three Seven, while its files are read; not at a restart. 10.0 s from there to "Go!", in the arcade 11.0 |
| This is your crew chief. The course is tough, so good luck! | the same on Dinosaur Canyon and Seaside; 5.7 s, in the arcade 6.7 |
| There's a crash coming out of turn three, so watch yourself! | Three Seven, laps 1 and 5 of 8 |
| You're running first ... ninth | Three Seven, laps 3, 5 and 2 of 8; Dinosaur Canyon, laps 3 (twice) and 4 of 4 |
| You're falling way behind; You're running last | Three Seven, when last |
| Try to make a hole through there | Three Seven, when the car two places ahead is within 2 segments (16 m), or in the first two places |
| Watch that red line on the tach | Three Seven, at 180 km/h and 7,800 rpm or more |
| What's your speed in the turns?; Try to stay low in them turns; You're running a good race | at 260 km/h or more |
| Better pick it up a little | at 100 km/h or less |
| You're slipping and sliding | Dinosaur Canyon, in a slide; "Careful, you'll melt the tires" doesn't follow for 6 s |
| You got plenty of gas | 1.7 s after a place, as in the arcade: Three Seven, lap 6 of 8; Dinosaur Canyon, the last lap; Seaside, the third checkpoint of the last 2 laps |
| Coming down to the finish line; You're in the final stretch | the last lap: Three Seven; the other two |
| Two laps to go | Three Seven, the checkpoint with two laps left, for DUSA's "Your time has been extended" |
| You're all over the track! | after a flip, by chance this or "Are you all right?" |

- `tools/arcade_voices.py` makes them sound like DUSA's recordings: the filter is measured on six lines that both games have
  from the same takes. Its header has the format.
- `src/race/sound/arcade_lines.c` loads the course's file with the race (193, 152 and 82 KB behind its ground, and behind the files
  that `race_start` reads to the ground's place first), and unpacks the line that plays into the last 26,880
  bytes of tone bank 2, ahead of the sound chip: 720 samples at once, then 336 a tick, where the chip plays 238. Song 25
  plays that place, and is stopped when the line ends. The crew chief's line is unpacked whole, as no ticks come while files are read.
- The places are the arcade's segments, which are its path's points, found in our sectors.
- Lines there that DUSA's coach has too come when they do in DUSA.
- The unpacking costs at most 1% of a frame, only while he speaks.

Checked in Mednafen and MAME, 2027-01-01: the places, laps and conditions against logs of 12 arcade races on the three courses, each
kind of condition at least once, and against the same of ours. The sound memory has each line as the tool built it, and the
files stay whole to the end of a race. Not run on a Saturn.

## The songs of sequence bank 1

This table is DUSA's coach.

The numbers are CCE's where it has the line. Songs 0-17, 24 and 25 play on control 6, 18-21 on 5 and 22-23 on 7. A line for control 6
or 7 is left out while either still speaks (`src/main/sound/play_sound.s`).

| song | line | when | whose moment |
|---|---|---|---|
| 0 | Hey! You're off the track | Dinosaur Canyon, over the edge at sectors 117-118 | DUSA |
| 1 | Seven laps to go. Hang in there | seven laps left: Three Seven, National Park, Desert City | DUSA, arcade |
| 2 | Five laps to go | five laps left: the same courses | DUSA, arcade |
| 3 | Guard that rear bumper | a car touches the player's rear: Three Seven, National Park, Desert City; again after 1.6 s | arcade |
| 4 | Are you all right? | a flip is over | DUSA, arcade |
| 5 | Turn around, you're going the wrong way | the wrong way sign starts, and every 2.6 s | arcade |
| 6 | Try to go easy on the car | any touch of a wall; again after 2.1 s | arcade |
| 7 | Nice recovery | a spin-out is over, above 180 km/h | DUSA |
| 8 | Great driving | Three Seven, checkpoint 5 of the last 8, so once a race with three laps to go, as in the arcade; at 240 km/h or more at Seaside, sectors 63 and 110, until the first time extension; Dinosaur Canyon, National Park and Desert City never | DUSA, arcade |
| 9 | Careful, you'll melt the tires | sliding at 200 km/h or more at one of the course's corners (`PLACES`) | DUSA; ours |
| 10 | Check your position | 10 s left on the clock | DUSA, arcade |
| 11 | Look out behind you | a car touches the player's rear: Dinosaur Canyon, Seaside; again after 1.6 s | arcade |
| 12 | You're looking good | a sector a course, on every other lap, if nothing is wrong; Seaside, checkpoint 8 | DUSA; ours |
| 13 | You can take him | a car within some 16 m ahead as the player comes to one sector: Three Seven 28, 67 or 73 by the laps left, on five laps of eight; Seaside 185, on the second to last lap; National Park 72 and Desert City 51, on every other lap | arcade; ours |
| 14 | Great! Your time has been extended | Three Seven, checkpoints 2, 4, 6; Dinosaur Canyon, 1 and 3; National Park and Desert City, the lap's first checkpoint on laps 1, 3, 5 | DUSA; ours |
| 15 | Terrific! Another time extension | Dinosaur Canyon, checkpoint 6; National Park and Desert City, the same on laps 2, 4, 6 | DUSA; ours |
| 16 | And they're underway | a second after GO | DUSA |
| 17 | The white flag is out. This is the final lap | the checkpoint that starts the last lap | DUSA, arcade |
| 18-21 | One, Two, Three, Go! | the start | DUSA |
| 22, 23 | Time extension | each checkpoint, 22 in the first half of the race and 23 in the second | DUSA |
| 24 | Better keep an eye on your time | 6 s left on the clock | arcade |
| 25 | the arcade's own lines (above) | | arcade |

The checkpoints are counted over the last 8, 4 and 2 laps of DUSA's three courses, so a longer race ends as a short one does.
In the last 4 seconds of the clock he says nothing about the driving, as in the arcade.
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
  nearness at once, and a car only ever gets one (0600D50C). The arcade says them when one of the
  player's rear corners is inside the outline of another car, 1.7 by 4.88 m, and no front corner is (0x14BC4), and so does he
  here (`rear_touched`), in a tick in which CCE's contact found a car. CCE's own sides won't do: by them a car that leans on the
  player's door is behind as soon as its middle is. The contacts are worked out behind coach_step, so `coach_touch` keeps them for the next.
- **"Try to go easy on the car".** DUSA wants a hard hit. The arcade says it at any touch of a wall, and so does he here.
- **"You can take him".** DUSA looks for two cars ahead all along the lap, and so he said it up to 17 times in a race of Three Seven.
  Here it is the arcade's: one place on some of the laps, none on Dinosaur Canyon. The arcade says it at Seaside even with no car
  near; here there has to be one.
- **A wall, a touch and the wrong way break his quiet spell,** as the arcade has none. He still doesn't talk over himself.
- **Seaside's silence.** There DUSA keeps the 60 seconds of quiet after "Time extension" to the end. Here it is 5 seconds, as
  on the other two courses, but "Great driving" stays as rare as there: not after the first time extension.
- **A flip, a wall or a spin-out isn't passed over.** DUSA drops what happens while he keeps quiet, and speaks of the cars
  around first. Here the line about a mishap waits until he may speak, and comes before the others.
- **He finishes his sentence.** A lap call or "Check your position" waits for the line he is on instead of being lost.
- **"Better keep an eye on your time"** is on DUSA's disc, but nothing in its code was found to play it. The arcade says it
  when its clock is at 6 seconds (0x4108; at 10 it says "Check your position"), so here it comes then.
- **Not in the game:** the line of DUSA's secret mode.
- **"Two laps to go"** is CCE's; DUSA has no such recording.

## Counted in races

Whole races, counted by a hook on the game's own request for a line. The arcade's are of its program in MAME, ours of the disc in
Mednafen at ARCADE, driven by a script in both, so the driving differs and only the size of the numbers compares.

| | the arcade | here |
|---|---|---|
| Three Seven, few mistakes: easy on the car / guard that bumper | 6 / 5 | 7 / 4 |
| Three Seven, clumsy | 5 / 1 | 7 / 4 |
| Dinosaur Canyon: easy on the car / look out behind you | 1 / 5 | 7 / 1 |
| Seaside | 2 / 3 | 8 / 4 |
| You can take him, Three Seven | 3 to 4, clumsy 0 | 2 to 4, clumsy 2 |

## What it costs

About 2 KB of the race program, which has 2.9 KB left (December 28), and none of the variables' room (COACH is the end of the unused
SLAVE_MODEL_JOBS). By the CPU's timer in Mednafen (phi/128, about 7,480 a 30 Hz frame), coach_step takes in split-screen on Three
Seven 8.8 a frame for both cars together, 0.12% or 0.04 ms, and 12 at worst for one car. That race kept its 30 steps a second
throughout. With one player it was 4.6 and 24 at worst, before the arcade's moments came in. Not measured on a Saturn.
