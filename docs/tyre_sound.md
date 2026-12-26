# Tyre sounds: DUSA vs CCE

Goal: DUSA's tyre sounds on CCE95, made by CCE's own sound system (as the
engine was, docs/engine_sound.md). The user's notes on each DUSA sound are in
docs/sound_lab.md; DUSA's slip channel is to be ported faithfully.

Car fields (DUSA / CCE, from the handling work): slip angle +0x5C / +0x68,
brake pedal +0x84 / +0x90, wheelspin +0x110 / +0x100, grip +0x10C / +0x70.

## DUSA (car tick 0602F7EA, 20 Hz; docs/engine_sound.md)

Slip and brake are channels of the same kind as the engine: a looped sample
with TL and pitch tables indexed by a value v, keyed on while v is in range.

| sound | when | sample | by v |
|---|---|---|---|
| slip (channel 1, type 1) | v = \|slip\| >> 10, 0-7; on from v 1 | tone 4, 0C200, 0x958 bytes, looped whole | TL 4 6 8 12 14 16 18, pitch 7800 780A 7818 7820 786C 788E 78B0 (v 1-7): higher and a little quieter as the slide grows |
| brake (channel 2, type 2) | v 1 while moving with the brake pedal > 200, back to 0 ten ticks after | tone 5, 0CD58, 0x59CA bytes, loop from F21E | only v 1 is sent: TL 0, pitch 7800 |
| peel-out | one-shot when the timer +0x166 reaches 10 (wheelspin onset, hard braking) and 3 (the spin ending) | tone 16, 25E25, 0x4D78 bytes, not looped, AR 11 | - |

## CCE

Sound effects are sequences: StartSeq 06007900 sends command 01 with a
control number, bank and song (sound RAM 25A00700); StopSeq 06007926 stops a
control number. The car's effect sounds come from 06037E28.

Traced over the user's drag take with every sound on. The drag itself had
no slide on purpose (a straight line), only a standing-start wheelspin and
hard braking to a stop; the setup before it had one slide under braking.

| song (bank 0) | when | code |
|---|---|---|
| 17, loop | on while moving on the ground with either axle's grip (+0x6C, +0x70) under 1.0; off at full grip. No change with how hard the car slides | 06039014 (state in car +0x1C3) |
| 19, one-shot | each time event flag +0x30 bit 13 is set: hard braking, and every 6 frames through a wheelspin launch | 06039014 |
| 18, one-shot | as the car stops on the brakes (6 km/h or less in the take; the countdown at +0x198 that fires it is not read yet) | 06038D6E |
| 27, one-shot | a contact event: flag +0x30 bit 6 on the ground, with +0x170 set and +0x30 bit 3 (the same path plays song 6 or 3 otherwise). Not a tyre sound | 06038E2A, in 06038DD8 |

On the straight, flat out at 200-307 km/h with no slide, song 17 switched
on and off a dozen times: the rear grip dips to 0.84-0.99 under power.
The slip angle stayed under 430 there, below DUSA's slip channel threshold
(1024), so DUSA is silent through the same drag. Through the launch
wheelspin song 17 plays throughout, and song 19 retriggers every 6 frames
for 1.1 s.

## Donuts (2026-10-24)

The user did donuts in both games, each between two pauses: a launch into
full lock, held, released, a second donut, then braking to a stop. Each
part is recorded alone over the same drive in build/snd/donut (DUSA from
dusa_donut_1900.mcs, CCE95 from cce_donut_1460.mcs; every replay follows
the live drive to the end). CCE95's tyre sounds are lab parts now:
squeal, screech, stop (soundlab.py, CCE_TYRES).

At full lock both games pin the slip angle at the clamp (13312), so DUSA's
slip channel sits at v 7; v 2-6 only pass by, a tick or two each, as the
slide builds and dies (an audible quick sweep).

| | DUSA | CCE95 |
|---|---|---|
| slide | slip loop, tonal (bands at ~0.9, 1.8, 2.7 kHz), 4 dB under the engine at v 7. v 1 to v 7: 5.5 dB quieter, pitch +15% (peak 773 to 891 Hz), as its tables say | squeal loop ~7 dB under the engine, plus the screech retriggered every 6 frames the whole time, pulsing 45-62 dB, noisy up to 6 kHz |
| wheelspin onset and end | peel-out one-shot, ~58 dB | screech, as above |
| braking to a stop | brake loop, ~3 dB over the engine | squeal and screech |
| at the stop | - | song 18 keys on but is silent: its sample address is the start of tone bank 1 |

A sound from tone bank 2 (582AE, then 71738 about 2 s later) also played
three times during CCE95's donuts (bank 1 song 5). Not a tyre sound.

## Space

The 1P sound files keep their sizes. Free in a race: 35 KB at the end of
the engine bank (10B00-19900) and 8 KB at the end of bank 1 (3AD00-3CE00).
DUSA's slip and brake samples need 25.4 KB, the peel-out 19.8 KB.

The 1P engine module drives up to 8 slots (24-31); DUSA's engine uses 6.

## The port (2026-10-24)

DUSA's slip, brake and peel-out now play in CCE95's 1P races, made by
CCE's own sound driver and decided by DUSA's rules on CCE's car fields.

- **Car tick** (patches/tyre_sound.s): CCE's car-tick sound routine
  06030AFA calls `tyres` before it sends the engine values. `tyres` writes
  |slip| >> 10, the brake hold (15 ticks: DUSA's 10 at 20 Hz) and a
  peel-out count and kind to the player-1 mailbox, 6F10-6F14. The brake
  hold skips car mode 9 (+0x5C, waiting on the grid): that mode zeroes
  +0x24 each tick and CCE's speed update refills it from the change in
  rpm, so revving with the brake held read as moving and squealed through
  the fast start (Reddit report, 2026-11-08). DUSA's +0x0C stays 0 on the
  grid, and its squeal never plays there. It lives in
  the part of 06039014 that started CCE's slide loop and screech, so those
  no longer start. Song 18 still starts at a stop, but it is silent.
- **Driver** (src/sound/engine): the 1P engine runs six layers on
  slots 24-29 (6FFE 7 -> 5). Slots 19-23 are reserved from the sequencer
  while a 1P race file is loaded (bank 0 tagged 'DUSA' at B1C0), as 24-31
  always are. After the player-1 engine, the driver calls the code in tone
  bank 0 when it carries that tag, and only once the whole file is in
  (04E3, set by command 8 and cleared by command 10).
  (Until 2026-11-19 every sound file reserved 19-31, the menus' SELECT.SND
  too, so the menu music had 19 voices instead of CCE's 24. During its
  fullest chords none were free when the confirm sound keyed its four
  notes: each took the same voice from the one before, and only the last
  played, on about 1 press in 10 in Mednafen. Other files now reserve
  CCE's 24-31 only.)
  (Until 2026-10-25 the reservation of 20-23 didn't last: the driver's
  voice monitor cleared it, so the sequencer could take them when slots
  0-19 were all busy. Fixed with the 2P sound, docs/two_player.md.)
- **Bank 0** (src/sound/bank0/tyres.s, assembled by
  tools/engine_convert.py into the three 1P race files): slip on slot 30,
  brake on 31, and the peel-out on 22/23 or 20/21 (left/right, detuned as
  in DUSA). They are layers 6-9 of the engine voice with table blocks 6-9,
  and they play through the driver's own layer routine 19AA, keyed on and
  off as DUSA's driver does.
  - Each peel-out starts on the other pair. DUSA's sequences start every
    one on fresh voices, so the last one rings on under it; restarting the
    same two slots cut it with a dip to ~15 dB at every count (seen on turn
    3). With two pairs only a third overlapping one, in its last ~0.15 s,
    gets cut. A slot is keyed off before it restarts, because a slot that
    is still keyed won't key on again, and set up at TL 255: TL 0 on a slot
    still releasing clicked.
- **Registers:** each sound's settings are DUSA's (sample, loop, envelope,
  LFO, pan, TL and pitch by v), read from GAMED.BIN or, for the peel-out,
  from DUSA's slots.
  - Level: direct 5 with TL + 7 gives the engine's lift. The peel-out gets
    3 dB less, because it has no DSP copy in DUSA.
- **Space:** 2.4 KB is left in bank 0. The brake sample is stored at half
  its rate.

Checked on a scripted drive from cce95_tyres_5000.mcs (the race on this
build; build/snd/script_cce_donut_test.txt: brake to a stop, a left
donut, brake again), recorded part by part in build/snd/tyretest.
Against the user's DUSA donut:

| | DUSA | CCE95 |
|---|---|---|
| slip at v 7 | 57.7 dB, peak 891 Hz | 57.6 dB, peak 891 Hz |
| brake | 64.8 dB | 64.4 dB |
| peel-out onset / end | 56.2 / 57.1 dB | 56.8 / 57.6 dB |
| engine (same frames) | 62.2 dB | 61.8 dB |

- **Slip:** v steps 1 to 7 through the same TL and pitch as DUSA's. Its
  spectrum matches band for band up to 12 kHz.
- **Brake:** matches up to 8 kHz. The half-rate sample adds images at
  8-12 kHz, -34 dB of its total against DUSA's -56.
- **Peel-out:** about 2 dB less below 1 kHz. Not chased.
- **Timing:** CCE's peel-out timer re-arms at 4 where DUSA's does at 3, so
  the end sound comes about 0.1 s sooner after the spin stops.
- **Replays:** takes don't replay across builds that change the sound
  driver (the SH-2 waits on the sound CPU in the menus), so the user's
  CCE95 donut can't be replayed on this build.

## Turn 3 with the same inputs (2026-10-24)

The user drove turn 3 of Three Seven in DUSA (build/snd/take_dusa_turn3.txt
from dusa_ta_standing.mcs: a run-up, a pause, the run to the corner, the
corner, a pause). In CCE95 the user drove to the back straight
(take_cce_turn3.txt). Then tools/dusa2cce.py put CCE95's car exactly where
DUSA's was 2.5 s before the braking point (cce_turn3_846.mcs ->
cce_turn3_aligned.mcs: position, angles, speed) and played DUSA's buttons
from there (build/snd/script_t3_dusa2cce.txt).

**Path:** CCE95 follows DUSA's to within ~3 units through the braking, the
slide and the catch (k 0-340, k = frames from the matched point). With the
buttons as mapped, CCE95 turns ~20 degrees more at the exit and hits the
outer wall (k ~390). That is input phase, as docs/conformance.md found for
turn 3 ("Turn-3 exit: input phase, not unwind"): with every button one
frame later (script_t3_dusa2cce_p1.txt) CCE95 stays within 3.2 units of
DUSA's path through the exit as well (k 0-560), at the same speed (265 vs
264 km/h at its lowest after the corner). Two frames either way or one
earlier, it runs 41-140 units off. A frame moves a press across CCE's
2-frame tick, and the corner amplifies it.

The table below is the first run (as mapped). At the one-frame-later phase
(build/snd/turn3p1, on the build with the peel-out pairs) the tyre events
land as close (brake 159/217, peel-out 167, 189, 197, 231, 241, 275, slip
back to 0 by 333 against DUSA's 332-335). There are no wall contact and
two course sounds right where DUSA has its two after the corner: song 20
at 472 (DUSA AE 11 26 at 473) and song 0 at 518 (DUSA AE 11 29 at 530).
build/snd/turn3p1/turn3_tyres.png plots both, and
turn3_<car|tyres|all>_dusa_then_cce95.wav plays DUSA's 7.5 s, a second of
silence, then CCE95's.

**Events** (k; DUSA's from its car-sound messages, CCE95's from the
mailbox and its sequence starts; recordings in build/snd/turn3, 10 s clips
clip_<game>_<part>.wav from the matched point):

| | DUSA | CCE95 |
|---|---|---|
| brake on / off | 158 / 215 | 159 / 217 |
| peel-out onset, end | 167, 188, 200, 233, 242, 275 | 167, 189, 201, 235, 243, 277 |
| slip v 1 -> 7 | 170, 176, 182, 185, 194, 200, 206-209 | 169, 175, 179, 185, 193, 201, 205 |
| slip back to 0 | 302-335 | 305-349 (CCE's slide unwinds more slowly) |
| narrator | AE 11 26 at 473, AE 11 29 at 530, after the corner | bank 1 song 9 at 200, mid-slide (bank 2 voice samples 602A6, then 71738 at 288; 65 dB, louder than the car) |
| crowd | AE 11 19 every 20 ticks from 482 (the grandstand) | none |
| contact | - | song 27 at 380 (the exit wall) |

- **Tyre sounds:** they match. Level through the corner is within 0.3 dB
  (brake 64.8/64.6, slip 57.8/57.5, peel-out 55.7/55.5), with the events
  1-4 frames apart.
- **What differs:** the reverb, the voices and the crowd. DUSA's slip and
  brake leave a reverb tail (~0.5-1 s, ~25 dB under them) that CCE95
  doesn't have (docs/engine_sound.md, Mix).
- **The voices and the crowd:** CCE's narrator speaks in the
  slide, on car flag +0x30 bit 1 (06039014's last part, 600-tick
  cooldown). DUSA's two lines come after the corner, from 0601D93C and
  0601DA1C, outside the car routines. DUSA's grandstand crowd has no CCE95
  counterpart here.

## DUSA's reverb: left out (2026-10-24)

On turn 3 the only gap left in the plots is DUSA's reverb. When the brake
or slip stops, DUSA's level falls 64 -> 39 -> 25 dB over ~0.2 s, and with
its reverb outputs (EFREG0/1, slots 0/1 +0x17) silenced it cuts dead, as
CCE95's does. The reverb also sits ~23 dB under the engine all the time.
In the user's blind A/B the two can't be told apart, so it stays out for
now.

If it is revisited: DUSA's reverb (its DSP steps 22-59, delays up to
0x2272) fits CCE's race DSP program in steps (CCE uses 67 of 128). It does
not fit in delay memory: it needs ~8,800 words of the 16,384-word ring,
and CCE's tunnel echo already uses ~12,300 (MADRS 0x2FFE). Sound RAM has
no room for a 32K ring. The choices then:
- DUSA's reverb exactly, dropping CCE's tunnel echo (DUSA has none on
  Three Seven, but has one on its other two courses).
- DUSA's reverb exactly, with CCE's echo taps cut from ~0.27 to ~0.17 s.
- An approximate reverb in the ~4,000 spare words.

## The start woosh (2026-11-09)

DUSA plays a woosh as the start lights leave on its standing starts: the
course-1/2 start task 060121A8 (armed at race set-up by 060120C8, flag
06078636) counts 20 Hz ticks after GO and at 20 sends AE 11 0E: tone 19,
36E63, 15,106 bytes, 8-bit, looped 3330-3B01, pitch 7800 (an octave down),
TL 0, direct level 2, centre, DSP input 4, AR 31, D2R 4, RR 10, keyed for 3
frames from 53.5 frames after its last grid tick, then left to ring out.
It plays on every standing start, not only fast ones (it is broadband,
5-12 kHz 10 dB over the rest at GO + 0.9 s). CCE plays nothing there.

CCE95 plays it as an 11th layer of the 1P engine voice (record 10, table
block 10 at 7F500) on slot 19, which the driver now reserves from the
sequencer with 20-31 (the sequencer keeps 0-18):
- **Timing.** The car tick sends the car mode +0x5C in place of CCE's
  throttle level (06030AFA's second long, 6F04-6F07; patches/tyre_sound.s),
  which the engine tables no longer use (their throttle offsets are all
  0xFF). The bank 0 code arms 29 car ticks while the mode is 9 (the grid)
  and keys the woosh for the last 2 after it ends: frames 535-538 against
  a last grid tick at 482 on Dinosaur Canyon. It counts car ticks, not
  driver ticks: the driver polls Timer A and rearms it when it notices, so
  its tick wanders between 180 and 220 Hz with the load. Each car tick
  writes the gear long (6F0C-6F0F), which nothing in the 1P driver reads;
  the code marks 6F0F seen (FF) and counts each fresh write.
- **Space.** Bank 0 has no room for 15 KB, and half the rate would cut the
  5-12 kHz that make it a woosh. In DAYTONA.SND (DUSA's three courses;
  DAYT2P.SND shares the bank, untouched) tone bank 1 ends in 8.4 KB free,
  and CCE's screech (312BA, 11,017 bytes, voice 5) no longer starts: voices
  24 (38C40) and 4 (39D2E) move into the screech's space, and the woosh
  takes 38C40-3C744, 1.7 KB to spare (tools/engine_convert.py woosh_room).
  The layer's sample address points there, outside bank 0.
- **CCE's courses (2026-11-18).** National Park and Desert City have
  standing starts too, and DUSA plays the woosh on every standing start, so
  DAY3_1P.SND and DAY4_1P.SND carry it as well (they had kept the layer
  silent until then). Their tone bank 1 (the race's area map: 198E6 and
  19900, both 0x23680 long) holds the same CCE samples in another order,
  full to its end: CCE's squeal (voice 3, 5,586 bytes, song 17, the slide
  loop) and screech (voice 5, 11,017 bytes) with voice 17 (5,597 bytes)
  between them. Voice 17 moves down into the squeal's place and the woosh
  follows it at 26F52 and 26F92, 1,498 bytes to spare
  (tools/engine_convert.py woosh_room_cce). Neither the squeal nor the
  screech starts since the tyre port, so this costs no sound today, but
  playing CCE's slide loop in DUSA's gaps (OPEN_ISSUES) would need room for
  the squeal again on these two courses.
- **The engine voice must be keyed.** The woosh is a layer of the 1P engine
  voice, and the driver keys that voice only when the rpm it is sent
  changes. Since patches/gearbox.patch rests the rpm at 0 at a stop (as
  DUSA's needle does), an untouched car sent 0 from the race's start: no
  engine on the grid and no woosh unless the player revved before GO. The
  car tick now sends the rpm at least 1 (patches/tyre_sound.s, 06030B20),
  the engine tables' same idle step.
- **Level.** As the peel-out (DUSA direct level 2, TL + 15 at our direct
  level 5), one step louder for its small DSP copy: TL 14, DSP input 4.
  Normal start, Dinosaur Canyon, GO + 0.9 s: 2-5 kHz 39.2 dB (DUSA 39.1),
  5-12 kHz 40.8 dB (41.1). In the full mix DUSA's tail 0.1 s on read 2-4
  dB over ours, which looked like reverb left out.
- **Isolated (2026-11-14), it's the same sound.** soundlab.py's `woosh` part
  (DUSA tone 19, CCE95 table block 10) soloed, each standing start recorded
  twice, woosh on and woosh off, and the takes subtracted: what's left is the
  woosh with its DSP send's output and nothing else (the lab leaves
  CCE's countdown beeps and some race sounds on, and the subtraction takes
  them out). On Seaside and on Dinosaur Canyon the two wooshes correlate at
  0.999, ours is within 0.5 dB of DUSA's at every moment from the onset to
  2.5 s and within about 1 dB in every band, and their difference is 26 dB
  under the woosh. DUSA's stops dead 2.7 s in, about 40 dB under its peak;
  ours fades a second more. Clips and plots in build/woosh_ab. DUSA's lab
  cave moves for Seaside, whose race data sits at 0029F000 (low work RAM is
  zero at 002F6F20-002F8000 there), and its states have to be on the grid,
  after the course has loaded.
- **Standing starts only.** The task's counter (060788AC) is set at race set-up (060120C8): 1 on Dinosaur Canyon
  and Seaside, 60 on Three Seven (0607EAD8, the course, 0), so it never reaches 20 there and the rolling start has
  no woosh. It goes with the start lights, whatever the pedals do. Ours keys it only when the grid mode ends, so the
  Three Seven rolling start is silent too: the isolated takes from a Time Attack rolling start are identical, woosh
  on or off.
- The bank 0 code and its tag moved from B1A0 to B1C0 for the extra
  record, in 2P too (src/sound/engine finds them there).
