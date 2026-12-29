# Attract mode: DUSA vs CCE

The user's goal (2026-10-24): CCE95's attract like DUSA's, with DUSA's sound
and camera work. It should open at once on the Daytona theme and DUSA's
opening shot (CCE fades in), and end with DUSA's DAYTONA USA logo sliding
in with a crash shake. Start there fades into CCE's main menu (today CCE's
title crossfades in over its demo).

## Survey (2026-10-25, boot with no input, frame = 1/60 s)

Screenshots every second and around each transition, audio recorded, CD
Block commands traced (scratchpad attract/).

DUSA:

| frames | |
|---|---|
| 360-660 | Saturn logo, SEGA licence |
| 720-1244 | black (loading); CD track 3 starts ~1.9 s before the cut |
| 1248 | hard cut to the demo: a sky shot tilting down onto Three Seven's straight as the rolling-start pack comes at the camera |
| 1248-4008 | demo race, trackside and chase cameras, PRESS START BUTTON, AM2 logo top right, ranking table scrolling over it from 2280 |
| 4010, 4012 | one black frame, one green frame |
| 4014-4034 | white striped title background at once; a pale ghost of the logo in place; the black DAYTONA USA logo slides in from the left |
| 4034-4040 | arrival shake (doubled letters) |
| 4078- | PRESS START BUTTON blinks; the title holds to ~4600 |
| 4620-5280 | white credits: SEGA, AM2, SEGA SPORTS; CD track 2 (9 s jingle) from ~4520 |
| 5340- | the next demo, Dinosaur Canyon, with its own ranking; the cycle goes on |

DUSA's attract music is its CD track 3 (57 s; the recording matches it at
0.99 from 18.8 s to 75.8 s, so it carries on under the logo and title);
track 2 is a 9 s jingle at the credits. Neither is on CCE's disc (best
match against all 30 CCE audio tracks: 0.29).

CCE:

| frames | |
|---|---|
| 360-1980 | Saturn logo, SEGA licence, SEGA SPORTS, trademark notice; silent from ~540 |
| 2090-2100 | the race start plays CD track 18 (94 s) |
| 2100-2150 | fade in from black to a trackside shot of the pack mid-race; the song comes in at 2131, mid-fade |
| 2160-6720 | demo race on Three Seven: ranking table from the first frame, high and overhead cameras; track 18 under the race sounds |
| 6720-6900 | the DAYTONA USA CIRCUIT EDITION title crossfades in over the still-running demo |
| 6900- | title with Press Start Button; track 18 plays on (80 s in at 6800) and fades out by itself at its end |

Music level, fitting each recording to its CD track sample by sample in
2 s windows: DUSA's track 3 at gain 0.42 (the track explains 96% of the
recording's power), CCE's track 18 at 0.41 (90%; CCE's demo race is a
little louder). Both tracks open with 2 s of silence, so a play command
is heard 2 s later.

## The opening (patches/attract.s)

make disc puts DUSA's track 3 in track 32 and track 2 in track 33
(tools/mkdisc.py --from, docs/music.md). The attract demo plays track 32 in place of
18. CCE's fade-in is held black until the CD drive is playing audio, then
the colour offsets go to their targets in one call (the fade engine's
state 2), so the demo appears on a hard cut. The hold only takes fades
in (offset below its target): fades out, as after Start, run as CCE's.

The engine writes VDP2 from the race loop, wherever in the frame the loop
happens to be, so the cut's first frame was black down to the line the
write landed on and the opening shot only below it (the user saw it on
Three Seven, 2026-11-17: one frame of another picture before the
opening). The cut now waits for vertical blanking (VDP2's TVSTAT) before
it lets the engine write, at most a frame once per demo: every demo's
first frame is now whole. Checked frame by frame on all three DUSA
courses and on Three Seven's second time round.

Measured from boot with no input (CCE95's frames moved by the appended
tracks, so they aren't vanilla's):

| | DUSA | CCE95 |
|---|---|---|
| song's play command | 1230-1240 | 2090-2100 |
| first beat (track 2.0 s) | 1245 | 2147 |
| hard cut | 1248 | 2146 |
| music gain | 0.42 | 0.40 |

## The title (patches/title.s, tools/title_convert.py)

DUSA's title, frames from its first slide frame (t = 0), from register
dumps every frame:

| t | |
|---|---|
| -4 to -2 | display off |
| -1 | display on, one green frame: the back colour, before the background layer has its map |
| 0-21 | NBG3 (the black logo) X scroll 336 - 16 t: it slides in from the left; DUSA writes two more map columns a frame so it doesn't wrap round |
| 23-30 | the shake: X -8, 8, -4, 4, -2, 2, -1, 1 |
| 31-61 | X -1 on odd frames, 0 on even ones |
| 64- | PRESS START BUTTON (NBG3 rows 23-24) 4 frames on, 4 off |
| 600 | display off, then the credits |

NBG2 is the white striped background with a pale ghost of the logo, which
shows beside the black one as a drop shadow. Both are 16-colour 8x8 cells.
In SCROLL.BIN, LZSS streams: at 0x400 the 556 chars (DUSA decompresses
them into VRAM at the title), at 0x7643 a font holding PRESS START BUTTON
as 22 x 2 cells, at 0x8F84 the logo map, at 0x9374 the background map.
The palettes are in APROG.BIN. Start: DUSA holds 15 frames, then cuts to
its game select.

CCE's attract keeps its own title loaded through the demo: DEMOTTL.BIN, a
list of blocks for VRAM, CRAM and work RAM the demo doesn't use. At tick
0x906 of the demo (77 s) it crossfades the CIRCUIT EDITION title in over
the demo in hi-res, then shows it still for 15 s.

CCE95 instead:
- tools/title_convert.py writes DEMOTTL.BIN from DUSA's files: the chars,
  the PRESS START cells and both maps, staged in VRAM at 0x40040, and the
  palettes into CRAM palettes 48, 49 and 53.
- The demo ends at tick 1407 (46 s). The first black frame is 2760 frames
  after the opening's cut, as in DUSA, and the song carries on under the
  title, ending 8 s in, as in DUSA.
- title_start (in place of CCE's title start, 0602F564) waits for VBlank,
  turns the display off, and copies chars and maps to DUSA's VRAM banks.
  It sets VDP2 as DUSA's title, except that NBG3's plane is 2 pages wide
  with the second blank, so the logo slides in without wrapping round. It
  stops the race drawing as CCE's still title does.
- The attract runs at 30 Hz, so the title's frames run from the VBlank-IN
  interrupt: title_vbl is chained ahead of CCE's handler while the title
  is up.
- title_tick (in place of CCE's blink, 0602F7C0) ends the title at t = 600
  as CCE's timeout.
- Start, or the timeout, goes through CCE's fade to black. In the race's
  teardown, title_leave gives the VBlank vector back and restores the
  registers CCE's own title never touched (PLSZ, PNCN2, NBG2's map,
  PRISA) to the race's values.

Checked frame by frame against DUSA, side by side:
- The four frames between the demo and the slide.
- The logo's position in every slide and shake frame (the same pixel).
- PRESS START's blink.
- The song's level under the title (it explains 93-98% of the recording,
  DUSA 87-95%).

Checked on the way out:
- Start fades to black in 36 frames, then CCE's main menu loads and fades
  in.
- After the timeout come CCE's logos and the next demo, Dinosaur Canyon,
  with the title again.
- From the menu, an arcade race looks and plays as before.

Start in the demo (2026-10-30): CCE answered it with its own title page
(the main menu's PRESS START, then Start again). DUSA's Start in its demo
cuts to its title, slide, shake and PRESS START as at the demo's end, and
times out after the same 600 frames into its logos (checked in DUSA from
boot). Here src/attract.c's attract_entry takes Start from the pad
(060072C6, pressed this frame) while the demo runs and brings CCE's tick
up to the title, as at the demo's end, so CCE's routine doesn't see it and
the title doesn't take it as its own Start. DUSA's Start also cuts the
song off, so it sets the CD audio volume to 0 (06007C90, level 0; CCE's
own Start faded it out); the race's teardown sets it back to 6 (06028D58)
whichever way the title ends. Pressed in the dark before the
cut, it waits for the cut (the opening shows a frame first). With the
ORIGINAL attract only: CCE's own half of DEMOTTL.BIN puts its code back.
Checked from boot: Start in the demo, then the title and its timeout into
CCE's logos; Start in the demo, then Start on the title into the main
menu; Start just before the cut.

Differences from DUSA:
- DUSA's green frame is black here.
- The demos cut straight to the whole scene, without DUSA's seven frames
  of bare sky and ground ("Camera work" below).
- Start fades out (the user's choice) where DUSA holds and cuts.
- After the timeout come CCE's logos rather than DUSA's credits. The user
  is happy with that loop (2026-10-25): no credits.

## Camera work (src/attract.c, tools/build_attract.py)

DUSA's attract on Three Seven is three staged scenes, not one race. Each
scene places 20-21 cars (a track segment, speed and lane each; 0601FEC0)
and runs its own camera; at the cut to the next scene every car jumps.

| scene | DUSA frames | cars | where |
|---|---|---|---|
| 1 | 1249-1795 | 20 | a two-wide pack at full speed on the main straight, the Gallop last, to turns 1-2 |
| 2 | 1798-2944 | 21 | the back straight round to turns 1-2 |
| 3 | 2947-4008 | 21 | the same stretch, the same placement, other camera work |

The camera (060055BC) runs through 32-byte keyframes in 20 Hz ticks: a
camera position and a point it looks at, each fixed in the world or riding
with a car (car + Ry(yaw) Rx(pitch) Rz(roll) point, fitted to DUSA's own
camera to 0.01 units); linear between keyframes; a keyframe at time 0
starts a shot, -1 jumps. The look-at (06005294) has no smoothing: yaw =
-atan2(dx, dz), pitch = atan2(dy, d), d ~ 0.924 max + 0.383 min of |dx|,
|dz|. Scene 1: a crane down beside the straight looking at car 4 (8 to 4
units up over 1.6 s), a swoop alongside cars 2 and 1, then behind the
Gallop.

DUSA's opening tilt is a side effect of its pipeline: its sky and ground
(VDP2) follow the new camera at once, its 3D (VDP1) two ticks later. So
the first three frames show sky and ground alone with the horizon low,
the next four the same level, then the scene. CCE95 leaves that out (Alan,
2026-12-27: it read as a glitch, an empty scene): the first keyframe is
held through the dark with the 3D and its course blocks drawn, so the
cut's first frame has the road and the cars in it. attract_fade.s keeps
at least six ticks of dark before the cut, for that picture to be drawn
and on screen however soon the song plays.

CCE95: the attract's tick (060285AC) runs src/attract.c from work RAM
(002E2780, loaded with DEMOTTL.BIN, where CCE kept its title's map). It
calls CCE's tick, then sets CCE's attract camera (the struct at
*06052094: pivot, pitch/yaw/roll, offset 0 so the eye is the pivot) from
DUSA's keyframes, built at build time from DUSA's APROG.BIN, with CCE's
atan2 (06047E0C). It keeps DUSA's keyframe logic in 20 Hz ticks and
interpolates for CCE's 30 Hz. DUSA's car n is CCE's player car for 0 and
the n-th AI car (060FD400 + 0x100 (n - 1)) otherwise: CCE's AI cars keep
position at +0 and pitch/yaw/roll at +0xC, as the player car does.
CCE's attract runs a demo on
each of its five courses in turn (0601335C holds the demo's number, 1-5,
and the course byte 06054920 is one less), then starts again on Three
Seven; DEMOTTL.BIN is loaded again for each, so the scene code starts
fresh. DUSA's scenes run on DUSA's three courses (see "Dinosaur Canyon
and Seaside Galaxy" below); on CCE's own two, National Park and Desert
City, CCE's demo plays with CCE's camera, opening and ending on the song
by the same clock. (A scene's camera must only run on its own course:
Three Seven's crane on Dinosaur Canyon is off the course, and the road
drawing, 0602A2FC from 06029A78, read through a bad pointer and stopped
on a CPU address error.) The C is built with SH-2 GCC 14.2 in
tools/sh-gcc (gitignored; copied from another project).

Checked numerically, not by eye (2026-10-25), with a Python model of
DUSA's camera (the keyframes from APROG.BIN, the car transform, the
look-at), each game recorded every tick:
- The model against DUSA's own camera, from DUSA's keyframe pointer, time
  and cars of the same frame: within 0.013 units and 0.3 degrees over
  scene 1 (552 frames). With the cars of the frame before it is 3.5 units
  off, so DUSA's camera reads the cars after they move.
- CCE95 against the model, from the cars its camera read (sampled with a
  breakpoint at the tick's entry, 002E2780): within 0.003 units and 0.11
  degrees on all 270 ticks, apart from the opening's tilt (gone since).
  Samples at frame ends aren't enough: CCE's 30 Hz loop drifts against
  the 60 Hz frame, so a frame-end sample sometimes holds the cars of the
  next tick. Watchpoints show that the camera and the car draw read the
  same car state every tick.
- DUSA against CCE95 at the same scene tick: the eye of the opening crane
  (fixed in the world, ticks 0-33) is the same to 0.01 units. Everything
  that rides with a car or looks at one is off by exactly where CCE's
  cars are. DUSA's pack is two lanes, 8 units apart, from x 157 back to
  76, at 68-84 units/s, faster at the front. CCE's demo race has its cars
  spread over 435 units at 55 units/s: car 4 starts 66 units nearer the
  camera, so the crane whips round it 0.5 s early.

Time base: DUSA's camera steps at 20 Hz and holds each step for 3 frames.
CCE95 steps at 30 Hz. Every sixth frame (each 1/10 s) both show the same
instant; between those, CCE95 shows in-between positions.

### Cars (tools/attract_record.py, src/attract.c)

DUSA places a scene's cars from its table (segment, speed, lane) and then
drives them as drones (0600E71A: AI, physics, contacts between them). In
scene 1 the faster cars run into the slower ones in turn 1 (yaw kicks of up
to 37 degrees a tick), and a car far from the camera runs a cheaper mode
(flat, its angles held) until it comes back into range. So the cars are
recorded, not modelled: tools/attract_record.py boots DUSA in the
debugger with no input (the demo is the same every run) and samples its
car array every frame. Each car's draw state comes with it: DUSA's draw
loop (0600B914) skips a car whose flags (+0) carry none of the detail
levels 0x00E00000, about 120 units out; nothing else in the attract moves
the drawn car (+0x1B4 and the crash offsets stay 0).

DUSA's scenes follow one another tick after tick (scene 2's first tick
is the one after scene 1's last; the camera moves to the next scene's
first keyframe on the same tick), 183, 383 and 354 ticks; scene 3 ends
where the demo cuts to the title. Scenes 2 and 3 place the same cars the
same way, but don't run the same (up to 6 units apart from the first
tick), so each is recorded.

The tracks (tools/build_attract.py) ride in DEMOTTL.BIN, one piece per
course: Three Seven 102 KB (three scenes, 19, 20 and 20 cars), Dinosaur
Canyon 53 KB, Seaside Galaxy 54 KB. The race start reads the file whole
to 0x220000 and copies its blocks out (06007D94), then reads the course's
ground file over the buffer, also from 0x220000. Work RAM snapshots
through all five demos: from the ground file's end to 0x2DC000
(CMVDATA.BIN) nothing is loaded or written (0x280000 holds the leftover
logo program, the disc's root file 0, which is loaded again before each
demo). So the pieces go top down from 0x2DC000, Seaside Galaxy's first
(its ground file is the longest, to 0x2AA576), at 0x2A8CC8, 0x2C1C6C and
0x2CEB84; each is past its own course's ground file, and a piece under
another course's ground file is simply loaded over after the copy. The
file (245 KB) outgrows its slot, so tools/mkdisc.py moves it to the end
of the data track; the read makes every cut come about 27 frames later
than with CCE's file, on the song's beat as before.

src/attract.c plays them back: from the cut, each 30 Hz frame puts every
car where it is at that moment by the wall clock (between DUSA's two
ticks around it, as the camera is), sets CCE's detail level (+0x98: 4, 3
or 2 by distance from the camera, as 0603FABE does, or 0 where DUSA
doesn't draw the car), and keeps CCE's AI cars past DUSA's off CCE's list
(count 060529AC, next +0x84), so nothing moves, draws or meets them. At
each scene's first tick every car is placed afresh and the list's count
set; the links always run on to the next car, since the slave CPU walks
the list (0603E60C) while the master sets it (cutting the list with a 0
link crashed Seaside Galaxy's fourth scene, which has more cars than the
third: a walk with the new count ran off the end). CCE's AI cars keep
their own models.

CCE's AI update runs after the attract's tick, on both CPUs (0603E340 on
the master, 0603E394 on the slave, a routine per detail level through the
tables at 0603E388 and 0603E3DC), and it moved each placed car on by CCE's
own state: a step along CCE's path, and the pitch and roll of the road
where CCE had the car (0603EAAA writes them from its segment table). The
per-tick check below reads the cars before that, so it didn't show; on
screen a car near the camera sat rolled and shifted (the "sits
differently" further down). patches/attract.s now sends every level through
ai_gate: while src/attract.c places the cars (ai_hold, 0603CD34, set from
the first attract tick on DUSA's courses, and only in the attract) it
lets CCE's routine run, for what the drawing needs, and puts the car's
position and angles back as placed. Read at the end of a frame, every
AI car now holds exactly what src/attract.c placed.

The slave CPU draws its share of the cars (the job 0603E60C, started from
0603E488) through its own cache. Its AI update purges the cache car by car,
but the last car's lines stay cached, and src/attract.c then places that
car again in the next tick, on the master: the slave drew it once more from
its stale lines, where it was a tick before, beside the master's fresh
copy (found by the user on Dinosaur Canyon, 2026-10-26: car 8, the last in
the list, ahead of the Hornet "jumping every few frames"; in VDP1's command
list those frames hold the car twice, once in the master's commands and once
in the slave's). patches/attract.s now starts the slave's draw job through
slave_draw, which purges the slave's cache first, as its AI update does.
Over the same 50 frames the car's outline no longer changes between ticks.

CCE draws the course by the sector of its course map (CSn_BLK.BIN) under
the camera's eye: the view build finds it (0602A6EC) and keeps its record
at +0x60 of the camera struct, and the course drawing (06029D8C) draws a
run of course blocks from the sector's own, as many as the record's count
for the way the camera looks (its first byte looking along the course,
its second looking back; Seaside Galaxy takes one off), and the blocks the
record lists (0602A118). DUSA's cranes hang off the road, over no sector
(Seaside Galaxy's opening, beside the bridge over the sea), and the
drawing then read the count and list through a null record: random
blocks, and too many (the user's report, 2026-10-26: the bridge not
drawn, cars flickering, single-digit frame rates).
patches/sector_fallback.s takes the sector nearest the eye when none lies
under it (by the centre of its quad), and failing that the sector of the
car the camera follows. The car's sector was the first fix, but a crane
looks at the car from tens of units away, and a run of blocks from the
car's sector missed the course around the crane; from the nearest
sector the opening draws the bridge, its tower and deck under the cars as
DUSA's does.

The detail level is set after the tick's camera: CCE's attract routine,
which runs first in the tick, leaves its own camera in the struct, and the
level came from that camera's distance.

A drone coming back from DUSA's cheap mode jumps to where it should be,
up to 100 units in one tick (Dinosaur Canyon and Seaside Galaxy have
several, one car at a time); DUSA shows the jump on its next 20 Hz frame,
so src/attract.c holds a car whose tick-to-tick move is over 12 units
(4 units is 300 km/h) instead of sliding it across the in-between frames.

Checked per tick at the view build (06029CA0, after the cars are placed
and before they're drawn), from a fresh boot through the whole demo:

| scene | CCE ticks | cars vs DUSA | camera eye | camera angles |
|---|---|---|---|---|
| 1 | 275 | 0.0001 units, 0.005 deg | 0.014 units | 0.35 deg |
| 2 | 574 | 0.0001 units, 0.005 deg | 0.006 units | 0.34 deg |
| 3 | 531 | 0.0001 units, 0.005 deg | 0.011 units | 0.68 deg |

Every car is drawn exactly where DUSA draws it. The demo still cuts to the title 2764
frames after the cut, as before.

The clock is the VBlank count (2026-10-25, the user's first real Saturn
run): CCE's race loop holds 30 Hz only while a tick's work fits in two
frames. Mednafen never drops one here (one 3-frame tick in the whole demo,
at the title), but on a Saturn the busy shots do, and a clock counting
ticks (+2 frames each) let the scenes and the title run late against the
song. At the cut src/attract.c points the VBlank-IN vector at
patches/attract.s's demo_vbl, which counts frames and goes on to the
handler it replaced; the camera and cars read the count. CCE starts the
title by its own tick count (1407), so once the count says the demo is
over (2762 frames, where the 30 Hz demo got there) its tick is brought
up to the title. title_start chains its handler in front as before;
title_leave, in the race's teardown, gives back what demo_vbl replaced.
Checked: in Mednafen the clock reads the same frames as before (the
per-tick table above holds); with 40 frames added to the count mid-demo,
as a run of dropped frames would, the title comes 40 frames sooner; the
vector is demo_vbl through the demo, title_vbl through the title and
CCE's own (06005568) after the title or after Start in the demo.

Side by side at the same moments the shots match: the crane over the
pack, the swoop alongside car 2, the shot behind the Gallop, the
grandstand cranes of scenes 2 and 3, the Gallop through the turn. Still
different: CCE's ranking table and Press Start, where DUSA has its AM2,
SEGA and copyright marks and from scene 2 its own scrolling Ranking;
CCE's car models (the AI cars are CCE's); CCE's trackside scenery. A car
close to the camera also sat differently on screen: CCE's AI update had
moved it after the placement (see Cars above; fixed 2026-10-26).

### Dinosaur Canyon and Seaside Galaxy (2026-10-26)

DUSA's demo picks its scene list by course (0605F5EC + 4 x course; a
second set at 0605F62C, chosen by a flag never set from boot) and plays
920 ticks, but 60 fewer on Seaside Galaxy (06008984: 0x398, minus 60 for
course 2), so its title comes 3 s earlier in the song. From boot with no
input DUSA plays Three Seven, Dinosaur Canyon, Seaside Galaxy, each
opening on the song (its Play command for track 3 just before each cut),
and round again.

| course | scenes (ticks) | cars | DUSA demo frames (state 2 -> 3, 4 -> 5) |
|---|---|---|---|
| Three Seven | 183, 383, 354 | 20, 21, 21 | 1244-4009 |
| Dinosaur Canyon | 920 | 10 | 5326-8091 |
| Seaside Galaxy | 123, 103, 103, 531 | 18, 12, 8, 10 | 9472-12057 |

tools/attract_record.py records all three in one boot. A demo's first
scene starts on the first car tick after DUSA's attract state goes to 3
(state 2 places the cars once before); a later scene where at least 8
cars jump and every active car does (single cars jump mid-scene too, back
from the cheap mode). Three Seven's recording is the same as before, bit
for bit.

src/attract.c keeps one keyframe table and a scene list and cars piece
per course (dusa_attract.h). CCE has 19 AI cars in its Dinosaur Canyon
demo and 29 on Seaside Galaxy, more than DUSA's 9 and 17. The demo ends
by the wall clock on every course: 2762 frames after the cut, 2582 on
Seaside Galaxy; on CCE's own courses too, so a Saturn that drops frames
there still brings the title in on the song.

The title holds 600 frames as DUSA's, but 780 on Seaside Galaxy
(patches/title.s: title_tick sets the limit, and title_vbl's cut to
black, from the course), so the song, which starts 3 s earlier against
the title there, still ends under it. (DUSA's own credits cut the song's
last second there.) CCE's own title timeout moved to tick 2400, past the
title's end at any tick rate.

Checked:
- Every demo opens on the song: from boot, the cut comes 5-6 frames after
  the drive reaches PLAY on all five courses (cuts at 2173, 6799, 11531,
  15771, 20388), as the first did.
- The title comes 2765 frames after the cut on Dinosaur Canyon, 2587 on
  Seaside Galaxy (the cut to black after 604 and 784 frames), and at
  2738-2768 on National Park and Desert City.
- Per tick at the view build: every car within 0.0001 units and 0.005
  degrees of DUSA's on Three Seven and Seaside Galaxy (0.13 units on
  Dinosaur Canyon, at a 12-unit jump); visibility as DUSA's.
- The camera against DUSA's own every frame on Dinosaur Canyon: eye
  within 0.06 units, angles within 0.2 degrees.
- From a fresh boot with no input through all five demos twice (46000
  frames, 13 minutes): no exception, on either CPU.
- A 1P race through the menus (the menu script shifted 27 frames for the
  longer load) with and without the AI gate: every AI car and the player
  car at the same place in all 36 samples over 900 frames, bit for bit.
- Side by side at the same demo times the shots match. Still different:
  CCE's scenery (on Seaside Galaxy DUSA's bridge has a stone tower CCE's
  hasn't; on Dinosaur Canyon CCE's rock walls sit nearer the road), CCE's
  ranking overlay, and how far the course is drawn (below).

The close pass beside car 0 on Seaside Galaxy (about 26 s into the demo,
1.5 s long) showed no car at all in CCE (the user's report, 2026-10-26).
Its polygons were in VDP1's command list, and with VDP1 drawing
instantly (-ss.dbg_hh vdp1instant) the car appears: VDP1 ran out of time.
The car's shadow, drawn just before it, cost most: the camera sits 1.5
units off the car's centre, so the shadow's corner is 0.5 units off the
camera, and two of its three quads run past it to x = -858. DUSA's
shadow is the same model, but DUSA's polygon routine drops a polygon with
a vertex projected outside -400..400 (y -400..200), and draws only the
third quad. patches/near_clip.s now gives the shadow DUSA's rule (see
docs/car_model.md); the pass shows the car in every frame, as DUSA's,
and VDP1's list at its heaviest frame costs about 970,000 pixel steps
where it was 1,590,000 (DUSA's: 700,000; lines times line length).

How far the course is drawn: CCE's counts are shorter than what DUSA
shows. At the tunnel (about 10 s in) DUSA shows the concrete wall through
the far arch; CCE draws 8 blocks there and shows sky, and needs 12 to
draw the wall (tried by CCE's own fixed count, 06051614 = 1 and
06051610 = N, a debug switch at 060297AA). The user judged CCE's reach
fine as it is (2026-10-26); more blocks cost frame rate on the Saturn.

### Under the road (2026-12-29)

Alan saw the blue sky under the track in DUSA's demos. CCE cuts the course's polygons 1.25 units from the
camera (the literals at 06029F20 and, for the slave, 0602A100), where all else is cut at half a unit. DUSA's
cameras skim the road, so the road nearest the camera was missing, and VDP2's sky or ground showed in the hole. Every
picture of both games' demos was searched, with VDP2's screens off and a magenta back colour (screens_setup patched in
memory), at the same frames before and after. The moments, in frames from the cut:

- Three Seven 1928-1984, low beside the red car, bottom right (green there), and slivers at 1600, 2004, 2072 and 2700
- Dinosaur Canyon 412-450 (a strip), 538-636 (the largest) and 2490-2512
- Sea-Side 1570-1614, passing the car: about 20 pictures
- Desert City, CCE's own demo: 2574-2576, a corner
- Dinosaur Canyon 914-940 and 942-972: not the cut. CCE's course has no polygons between its cliff and the road's wall,
  nor past the road's edge at the tunnel mouth, where DUSA's has rock. DUSA's own disc has no hole in any of these.

A shot has its own near distance in its keyframe (tools/build_attract.py's NEARS; kf_t's jump, src/attract.c), and
CCE's demo on Desert City has 1 unit from DEMOTTL.BIN (tools/title_convert.py). CCE's own Three Seven demo can't have
it: VDP1 is out of time at 1870 already, and a closer cut opened a corner there. Both go into RACE.BIN's memory, which a race
loads afresh: the file is the same byte for byte. One short distance for every shot is no good. The road's nearest
polygons run far past the screen and cost VDP1 up to 17% of a frame each, and on Three Seven the red car, drawn last,
lost its side. So a shot is cut no nearer than it has to be, and in the two tightest, Three Seven's and Sea-Side's
beside the red car, the camera also looks a little further up, which takes the nearest road out of view (on Three Seven
the eye is 0.15 units higher too). At Dinosaur Canyon's tunnel mouth the eye is 3.25 units nearer the car's line, on the
crane before it up to 2 units along (all in SHOTS).

The sea beside Dinosaur Canyon's cliff wall (814-880) and under Sea-Side's bridge is meant to be there: DUSA shows it too.

### Course blocks (patches/course_list.s, tools/attract_vis.py)

CCE's choice of course blocks by the camera's sector suits a camera on the
road, looking along it. DUSA's cranes hang beside the road and look every
way. On Seaside Galaxy's opening, over the sea beside the bridge, the
sector nearest the eye changed between sectors on both roads as the crane
moved (0, 1, ... 11, then 7, 8, 12, 13, 15, 11, 15), each with its own run
and lists, and blocks of the far road across the divider came and went
(the user's report, 2026-10-26: "the other side of the street on the other
side of the divider has segments that blip out for a second"). Over
Seaside's demo CCE dropped a block on screen and took it back within two
seconds 28 times; 4 times on Three Seven, 3 on Dinosaur Canyon.

The user's idea: work out which blocks each moment needs and play that
back with the recording. tools/attract_vis.py runs the disc through
DUSA's three demos and samples, every frame, the course view matrix
(0605450C), the blocks CCE draws (the flags at 0605173C) and
src/attract.c's frame count, and reads every block's model (the table at
*06051738, a block per record of the sector map; Seaside Galaxy's go to
261: the run reaches the first 256, the rest come from sector lists, and
256-261 are placed by their record's kind, 0602A2A4, at 0604EDC8).
Per camera it draws every block's polygons into a z-buffer at half the
screen's resolution as CCE draws them: one-sided polygons culled as
06045C9C does, polygons past the far distance (render context +4, 319
units) skipped, polygons crossing the near distance cut there. A block is
on screen if it owns a pixel, or has a polygon too small to cover one
that isn't hidden. Checked against screenshots: the blocks' vertices
projected over the frame, and a block-coloured z-buffer beside it. It
doesn't know everything CCE draws: at Seaside's crossing, under the upper
road, it finds no block on screen where CCE draws the road, so the lists
keep CCE's own blocks (below).

tools/build_attract.py lists, per camera, the blocks CCE draws there, and
the blocks on screen that CCE draws at some other camera of the same
shot: CCE's choice without its drops. A block on screen is listed from
the camera before it shows to 15 cameras (half a second) after it last
shows, within its shot (a camera more than 10 units from the last starts
one), so a frame between two cameras has both cameras' blocks and a block
hidden for a moment (behind the bridge's tower, or a few pixels at the
screen's edge) doesn't blink. It keeps when each block comes and goes in
the course's piece of the cars data. Only Seaside Galaxy's demo draws its
lists (COURSE_LISTS); the other two keep CCE's choice.

src/attract.c follows the list by its frame count and keeps it (a count,
then the blocks, 16-bit) at list_at (06043C20). patches/course_list.s
points the view build's course drawing (literal 06029C9C) at course_draw:
with a list, it does 06029D8C's steps (the drawn flags cleared, the
camera's sector and facing, the drawing context) but draws only the list,
through 0602A118 as a sector's own list is drawn (placed blocks included;
master and slave share it); 0602A118 takes its list from list_of, which
gives the attract's when there is one. Outside the attract course_draw
clears list_at and goes to 06029D8C, so a race draws as before.

make attract-vis records the lists: a disc built with CCE's own choice
(COURSE_LISTS=0), the recording, then the disc with them. Again when the
attract's camera changes.

Checked on Seaside Galaxy, from boot, every frame of the demo:
- The blocks drawn are the lists' (flags against the stored stream, 1360
  frames).
- No block on screen drops and comes back (CCE's own: 28).
- Blocks drawn a frame: 17.3 on average, 36 at most (CCE's own: 14.3,
  24). Every tick still takes two frames (in Mednafen, which doesn't
  drop frames as a Saturn does).
- Screenshots every 10 frames against CCE's own: the changes add road
  and railings (the far road's end on the bridge, its cables, a hill),
  none remove any.
- From boot with no input through all five demos twice (46000 frames): no
  exception.
- The other four demos are untouched (the user's ask, 2026-10-26: Three
  Seven and Dinosaur Canyon were already right). From boot, every frame
  through two loops (38600 frames), against a disc without
  patches/course_list.patch or the lists: list_at is set only during
  Seaside Galaxy's demo, and Three Seven, Dinosaur Canyon, National Park
  and Desert City draw the same blocks (the flags at 0605173C) at every
  frame count, both times round.
- A 1P race through the menus: the player car where it was in all 36
  samples, bit for bit, but the AI cars part from 4450 on. The race runs
  CCE's code as before (course_draw goes straight to 06029D8C, list_of
  gives the record's list); a disc with only the course_draw jump, a
  check and a jump a frame, parts the AI cars the same way, and one with
  only the caves filled doesn't. So the race is sensitive to a few cycles
  a frame (both CPUs run AI cars, 0603E340 and 0603E394), not changed in
  what it does.

Done: the opening, the title, and DUSA's camera and cars on its three
courses; CCE's own two courses keep CCE's demo on the same clock.

## CCE's own attract as a choice (2026-10-27)

Asked for by a fan through the user: keep CCE's attract as it shipped (its
fade-in, its song, its demo length, its title crossfading in over the
demo), as an option, ours the default. The user's wording for the option:
Options > Sound > ATTRACT : ORIGINAL / CCE, matching the soundtrack's
"(original)". Since 2026-10-30 the choice is the attract's music and camera
only (the user): either attract ends on DUSA's title, and Start lands on it
from either (below).

The choice is 002FC3AB (0 ORIGINAL, 1 CCE), a settings byte the kernel's
boot clear zeroes and nothing else uses. pack_options and unpack_options in src/menu/save,
src/name/save and src/backup/save keep it in the backup: the settings' second packed byte
holds the ghost type (0-6) in bits 3-0 and unpacking only kept bits 2-0,
so the choice rides in bit 3; a backup from before reads as ORIGINAL.

Everything our attract changed is in a few places: the song (060294EA),
the demo's tick (the literal at 060285AC), the title's tick and timeout
(06031EB6, 06031EBA), the title routines (our title was written over
CCE's at 0602F564-0602F812) and DEMOTTL.BIN. So DEMOTTL.BIN now holds both
(tools/title_convert.py): CCE's attract in its first 56 sectors (CCE's
own blocks but its title's, and blocks that put CCE's song, demo tick and
title tick back in RACE.BIN); then ours
from sector 56, with blocks that put our values back. Both stage DUSA's
title: since 2026-10-30 either attract ends on it (the user: the choice is
the attract's music and camera, not the title), so CCE's own file, its
CIRCUIT EDITION title crossfading in over the demo, is no longer used.
Until then CCE's half was CCE's original file with CCE's three title
routines carried to work RAM at 0x2DB000.
patches/attract_choice.s sends the race start's load (06029272) to
src/main/load/load_attract_half.s, in the kernel's unused GFS_Load (0600A8B2), which
reads only the chosen half (GFS_Seek to sector 56 for ours) and copies its
blocks out as 06007D94 does. The fade-in hold (patches/attract.s) only acts
on DUSA's song, so CCE's fade comes back by itself.

Checked from boot with no input:
- CCE, against an unmodified CCE disc: each demo starts 2-3 frames later
  (the disc's layout), and from its start the title's crossfade (tick
  0x906, 4618 frames on), the timeout (0xAC8, 5518 on) and the next demo
  come on the same frames. Screenshots at the same moments: the title
  identical pixel for pixel; the fade-in and the crossfade differ only in
  the race under them (CCE95's cars and handling).
- ORIGINAL, against the build before: every demo's cut on the same frame
  and the same course blocks drawn at every frame count, through all five
  demos.
- The backup: CCE set, Options left through EXIT (which saves), a new boot
  from that backup: the choice back, the other settings as saved, and the
  attract plays track 18.

The row was on the Sound page from 2026-10-27; since 2026-12-28 it is ATTRACT MODE on
Options > ULTIMATE SETTINGS (docs/ultimate_settings.md), with a third value, RANDOM.

RANDOM (Alan, 2026-12-28): each demo is ORIGINAL's or CCE's, picked as it is about to load.
next_program calls pick_attract (src/main/program/pick_attract.s), which writes the pick to 002FC3AB, so
all that reads the choice reads it as before. It has to be there and not at the load of DEMOTTL.BIN: the
race's setup of the camera comes first (below). The next demo always loads RACE.BIN afresh and each half
of DEMOTTL.BIN puts in its own song, tick and title, so nothing of one attract is left for the other.
RANDOM itself is a byte of its own, 002FD763: the choice's place in the save is a single bit.
The seed is the minute and second of the console's clock at power-on, and the CPU's free timer goes into
it at each pick. The odds are even: over every minute and second, half the first picks are each one's. But
even odds give streaks, five or more of one in a third of all sittings of 14 demos (Alan had two in a row,
2026-12-28), so the same one never comes more than twice in a row (attract_run keeps the last pick and its
run). The demo and its song stay together: CCE's demo is 25 s longer than DUSA's song, and DUSA's demo would
cut CCE's song off (Alan, 2026-12-28: no mixing).

The title after CCE's demo stays up as long as DUSA's, 10 s (2026-12-29). From 2026-10-30 it was gone after
3 s, with the song cut off: CCE's title comes at tick 2310, and the race's timeout at tick 2400, set for
DUSA's demo, had been left in place. CCE's half of DEMOTTL.BIN now puts a timeout as many ticks after the title as our attract's
(CCE's own 0xAC8 is only 450 ticks later, and the title's ticks can come 60 a second: 8.7 s on Dinosaur Canyon), so
title_tick ends the title. CCE's song fades out as it does. Measured from boot, frames from the title's tick
to the next program: 208 before, 632 now, 640 after DUSA's demo. Seaside Galaxy's 3 s more are for DUSA's
demo only, which is that much shorter there.

## CCE's camera in CCE's demos (2026-11-01)

The user saw CCE's demos peek under the road: on CCE's own two courses in
our attract, and on every course with ATTRACT : CCE. Their shots are CCE's
scripted and trackside cameras (none of them runs the chase routine: watched
through all five demos), but the race camera patches (patches/camera.s)
applied: the 1P render setup wrote DUSA's chase framing into the scripts'
keyframes, and the race had DUSA's lens (160 for 224) and projection centre
(23 lines lower). Side by side with an unmodified CCE disc at the same
frames of the Three Seven demo, two shots showed the ground's green below
the road and one sat inside the car's roof.

Now the 1P render setup gives a demo CCE's camera whole when the attract's
demo number (0601335C) is set and either ATTRACT is CCE (002FC3AB) or the
course (06054920) is 3 or 4: CCE's framing in the view table and the
keyframes, CCE's lens and projection centre, and CCE's halfway yaw step, as
in two-player races. The same frames now match the CCE disc's camera, the
only difference the cars. Our DUSA demos are unchanged, and a 1P race's
camera is identical to the build before, every frame of the rolling start.

The setup runs before the race start loads DEMOTTL.BIN (frame 1999 against
2009 in the first demo), so the choice has to be set by then, as the backup
sets it at boot. At a demo's end the next program loads over this part of
RACE.BIN, which a race reloads.

## The menu's press-start page (2026-10-30)

B on the main menu goes back to the menu's own press-start page: in DUSA,
B on its game select goes back to its title. The menu (SLCT.BIN, title
states at 060418A2) draws that page on the main menu's own screen
(NBG0: CCE's grey background and CIRCUIT EDITION logo, 256 colours, VRAM
bank A1; NBG2: Press Start Button where the list was) and runs it as state
3 (600 frames, then the logos and the attract; Start goes on to the main
menu, which keeps the same background).

Now the page is DUSA's title (src/menu_title.c, tools/menu_title.py,
src/menu, menu_title). The menu runs at 704 x 448 interlaced, twice
DUSA's 352 x 224 each way, so every one of DUSA's 8x8 cells is four here
and every pixel 2 x 2. The menu leaves NBG1 empty and VRAM bank B0 unused,
and its VRAM access pattern already gives NBG1's and NBG3's characters
slots in B0 and their maps slots in B1. So while the page is up:
- DUSA's 600 characters (the title's 556 and PRESS START BUTTON's 44) are
  doubled into B0 at 0x40000 (2400 16-colour characters),
- NBG1 (16 colours for the while) shows DUSA's background, at its own
  maps (0x6C000, 0x6E000),
- NBG3 shows DUSA's logo and PRESS START, its planes two pages wide at
  0x70000 (the second blank), so the logo slides in from the left,
- NBG0 and NBG2 are hidden (priority 0), NBG1 and NBG3 don't blend, and
  DUSA's palettes are in colour RAM palettes 32, 33 and 37,
and the slide, the shake and PRESS START's blink run a field at a time
from the VBlank-IN interrupt, each step doubled from patches/title.s's.
It shows at once, as DUSA's does, where the menu faded its page in.
The menu's other screens set the screen-enable, window and NBG1 map and
scroll registers for themselves, and the main menu leaves them as they
were (Options turns NBG1 off; Records puts windows on NBG1 and NBG3, which
hid the background and cut the logo's flags), so the page sets each of
those to the main menu's own values (BGON 000F, no windows, NBG1 at its
maps and unscrolled, CHCTLB 0000) as it goes up.
Start goes on as the menu did (its hidden text blinks, then the main menu
sets itself up: the registers, palettes and NBG1's map are put back first,
and the main menu cuts in); the timeout fades out to CCE's logos with
DUSA's title, and the VBlank handler is given back as the menu leaves.

The blob (code and DUSA's characters, maps and palettes, 26 KB) lives in
TITLED.BIN's tail: the menu reads the file whole to 0x220000 when it
starts, CCE's own part ends at 0x2422EC, and the blob runs from 0x242300
to below 0x250000, where the menu reads its other screens; until now that
work RAM held whatever the attract left there. The three hooked calls are
each the only use of their literal in SLCT.BIN.

With CCE's attract chosen (ATTRACT MODE : CCE), Start in
CCE's demo goes to this page too, and it is DUSA's title there as well:
the choice is the attract's music and camera, not the title (the user,
2026-10-30).

Checked in a private Mednafen from boot: Start in the attract demo, Start
on its title, B on the main menu (B at six moments from 3150 to 3500:
DUSA's background up every time); with CCE's attract, Start in its demo
gives DUSA's title too; DUSA's title slides in, shakes, PRESS
START blinks; then Start gives the main menu as before, or no input fades
out into CCE's logos and the attract. Options, Records or Arcade, then B
back to the main menu and B again: DUSA's background and the whole logo
up each time, and Start from the page after Records gives the main menu.
