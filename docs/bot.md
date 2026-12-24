# The driving bot

A player for CCE that runs on the Saturn itself, from the pad, so a test that needs real play
(GitHub #13: winning every course in turn, then the staff roll) can run on a Saturn nobody holds,
and in Mednafen the same way. It wins by driving: no memory writes to laps, places or times.

## Where it lives

- **The 4 MB extended RAM cart, at 02400000.** The disc's own memory has no room: the crash
  screen's 1960 bytes are the only spare stretch that lasts through every program. The cart holds the
  bot's code, the courses' racing lines and the script, and a telemetry ring at 02700000 (1 MB).
- **The loader** (src/bot/loader.c, 80 bytes) takes the crash screen's place on a bot disc:
  src/main/main/init_and_load_crash_screen.s loads CRASH.BIN at boot and calls it. It checks the cart's ID (04FFFFFF reads
  0x5C for the 4 MB cart), loads DAYTONA/BOT.BIN into the cart through the kernel's file load
  (060058B4) and calls the bot's init. Without the cart the game runs as it is.
- **The bot** (src/bot/bot.c) repoints the kernel's raw controller refresh (its call of 0600BBC4,
  through the literal at 06006528, once a game tick). It lets the refresh happen, then writes
  player 1's buttons into the raw data, as SMPC reports a digital pad: port 1's 8 bytes at the
  pointer in 060131D0, `00 02` then the buttons active-low. The kernel turns those into the pad
  record at 060072C4 (held, pressed, repeat, held last frame), with its own repeat timing. So the
  game gets the bot's buttons exactly as a real pad's. (Writing the record over afterwards worked
  in a race, but not through a standing start.)
- **The tick must stay short.** It runs in the kernel's VBlank work. The first whole-line search, done
  every tick while the car waited to be placed, made the race setup read player 2's port as empty.
  The car then took the analog pad's inputs (+0x16A = 2), and sat on the grid with the gas held.
  Work that can be long is spread over ticks.

## What it does

- **The script** (the table in src/bot/bot.c): what to play, in order. A race step goes through the
  menus by what the game shows (the program byte 06019A21, the menu's title state 060418A2 and
  screen 0604236A, the course cursor 002FC22F) and answers the records' REPLAY? (0603C3D2).
- **The driver** (src/bot/drive.c), every tick of a race:
  - It finds the racing line's point nearest the car, and steers at a point further on, further
    the faster the car goes, with LEFT or RIGHT outside a dead band of 1.6 degrees.
  - It holds the gas unless the car is over the target speed: then it coasts, or brakes when well
    over. The target is the CPU car's speed where it slows for a corner, and none where it cruises.
  - It learns. Running wide to the outside of a bend lowers a speed cap for the stretch before it.
    The caps last for the race and for later races on that course.
  - Passing (PASSING, off for now) moves the aim to one side of a car ahead. In its first form it
    cost more than it gained.
- **Racing lines** (tools/bot_lines.py → build/bot/lines/<course>.csv): a lap of the leading CPU
  car, recorded in Mednafen from the drone table (060FC000, 0x200 a slot; slots 10-29 hold the
  cars as a list ranked by progress, so a car is followed by position from tick to tick). One
  point a tick: x, z and km/h.
- **The player's car**: 0605224C. It holds x and z (16.16) at +0 and +8, the yaw at +0xE (the
  heading is minus the yaw), and km/h at +0x34. The pad's TYPE A: B is the gas, C the brake.

## Running it

- `make disc BOT=1` builds build/disc_bot. After a change to src/bot/, `tools/bot_build.py --disc
  build/disc_bot` rebuilds BOT.BIN and writes it over the disc's copy in seconds.
- `tools/bot_run.py <cue> <out> <frames>` runs it in Mednafen with the cart. It reads the telemetry
  back and prints each lap: its time, places, speeds and braking.
  - It needs tools/mednafen/mednafen_cart.exe: the fork with debugger reads and writes of the
    cartridge slot. That is e350b4a, on the fork's master since 2026-11-27, built in WSL as
    windows-setup says.
  - Mednafen's own debugger reads stop at 02000000 without it.
- `--replay <run>/tlm.npy` makes the bot play another run's buttons blind instead of driving.
  The buttons are pushed into the cart before boot (struct replay in src/bot/bot.h) and counted
  from the tick racing begins (the race state's first 1; the rolling start takes no input).
  `--delay N` stands N ticks on the menus first. `BOT_MDFN_ARGS` passes Mednafen settings, such as
  the calibrated timing in tools/vdp1_lap.py. `BOT_HOME` gives a run a fresh home, so two runs start
  from the same save.
- On the Saturn, with the cart in: deploy and record with tools/hw_selftest.py. The screen and the
  sound are the readout there; the telemetry can't be read back yet.

## Ghosts (2026-11-28)

CCE ships a recorded run per course, DAYTONA/CS0-4_GST.PAD (12,288 bytes each). Two hidden
features play it:

- **The developers' ghost:** in Time Attack, hold X+Y+Z and press C at SELECT LAPS.
- **The developers' replay:** in RECORDS, pick Time Attack, then a course, then hold START and
  press C.

The file is the race's own replay recording: pad input, which the race feeds through a player's
input path. Under our handling, Sega's runs crash. tools/ghost_check.py plays the replay and prints
its speed.

The race writes the same recording for every race, at 00200000. It starts with a header:

- +0: 1
- +4: the stream's length
- +8 and +14: six bytes each of the car setup (the car, the gearbox)
- +20: the run-length pad stream begins

So a new ghost is the bot's own run. The steps:

1. The bot drives an 8-lap Time Attack race. Its script step's type is 1.
2. Take the 12,288 bytes at 00200000 once the race has reached the goal.
3. `tools/ghost_put.py <disc> <out> <course> <recording>` writes them over a disc copy's
   CS<course>_GST.PAD.

Checked on Three Seven: the bot's run put on the disc this way plays as the developers' replay at
248-313 km/h, its own laps. Sega's file falls to 60-145 km/h there.

## The optimizer (2026-11-28)

tools/bot_opt.py searches the driver's settings for each of a course's 64 stretches in Time Attack:
the speed to aim for, the aim moved across the line, and the aim further on or nearer (struct
stretch in src/bot/bot.h, written into the cart at 02620000).

- It works stretch by stretch, from a saved state. Each try loads the state, writes its settings
  and runs until the car is two stretches on. It scores the ticks taken, plus a penalty for each
  knock (a drop of 12 km/h or more in a tick) and for each tick far off the line.
- The tries: where the line bends, target speeds from 85% to 120% of the CPU car's speed there.
  Elsewhere the driver goes flat out. Then the aim moved across and along. Then random mixes.
- The settings it finds drive the same lap from a fresh boot (`tools/bot_run.py --settings`), and
  that race's recording becomes the ghost.
- About 45 seconds a stretch with 14 tries: an hour or two a lap, one Mednafen per course.

First pass on Dinosaur Canyon, five random tries a stretch: the defaults won everywhere. The lap
ran clean in 62.5 s, against Sega's 50.0.

## A player's lap: the power slide (2026-11-29)

The user drove 8 laps of Three Seven in Mednafen, Time Attack, manual gearbox, on the G29 in its
digital setup. The race's recording was taken from 00200000 while the game sat in the menus. Then
tools/ghost_trace.py played it as the developers' replay and logged the car every tick.

A replay feeds back buttons, so it needs the player's own KEY CONFIG. With a fresh save (TYPE A,
B the gas) the car coasted with no throttle. The trace runs with a copy of the player's home, save
included (`BOT_HOME`, `BOT_MDFN_ARGS="-ss.cart backup"`); the disc copy keeps the same save name.

Laps of 17.93-18.07 s, against Sega's ghost at 19.00 s and the bot at about 19.1. Turn 3, lap 2
(lap ticks; gear 3 is 4th):

| ticks | what the car does |
|---|---|
| to 382 | 4th, flat out at 324 km/h, straight |
| 385-403 | down to 3rd, steering full left, the gas held; brake and gas together for 4 samples (about 0.4 s); the slip angle grows to about -7,700 (+0x68) and the speed falls 323 -> 276 |
| 406-421 | brake off; a short countersteer right while the slip angle eases to about -4,300 |
| 424-466 | full gas in 3rd at 272-275 km/h, steering left again, the slip angle running down to 0 |
| 469 | up to 4th on the exit, 268 km/h |

So the slide is: downshift, tap the brake with the gas held and the wheel turned in, countersteer as
it rotates, then hold it on the gas through the corner. The car carries about 274 km/h through
turn 3, where the bot drops to about 245-260. The manual gearbox also tops out at 324 km/h against
the automatic's 313. The lap is saved as a line, build/bot/lines/t7_user.csv: 541 points, 1,528
units, 268-324 km/h.

## The learner (2026-11-29)

tools/race_ml.py works out a Time Attack race on this PC and keeps the race's own recording as the
course's ghost. The search runs in Python on the PC, and the Saturn's part is the recording. Its
output plays on a Saturn with no cart, as the developers' ghost or replay.

**The fast link.** The fork's `ml` branch (6e77402, pushed 2026-11-29) adds `fast_link <port>`
to Mednafen's automation: binary requests on a TCP connection from 127.0.0.1, in place of the action
file (tools/mednafen/src/drivers/automation.cpp, "Fast link"; the client is tools/fastmed.py). Nothing
in it knows the game. The exe is tools/mednafen/mednafen_ml.exe, built in WSL from a separate clone
of that branch (~/builds/mednafen-ml, `build_with_gcc494.sh`).

- Memory reads and writes.
- States saved to and loaded from memory slots: 4.7 MB, about 2 ms to save and 0.5 ms to load.
- Runs of frames with port 1's buttons held: a count of frames, or until a watched word changes,
  with memory read back in the same reply. The race tick is the word at 06019182, which the game's
  loop counts up once a pass.
- Nothing touches the machine between requests (frame_advance lowers SR.I when it pauses; this
  doesn't), so the same requests from the same state give the same race. A blind replay of 1,300
  ticks matched on every one.
- Mednafen exits when the connection closes, so a tool that dies leaves no emulator behind.

**How it learns.**

- **The driver** follows the CPU car's line (build/bot/lines), as src/bot/drive.c does: it steers
  at a point further on, holds the gas unless the line slows for a corner, and shifts on the revs.
- **The plan** is what has been learnt, by place on the course: bins of 4 units along the line,
  each with overrides of the steering (left, right), the pedals (coast, brake, brake with the gas
  held, gas) and the gearbox (down, up, stay). The driver plus the plan is the policy. The bins are
  the same on every lap.
- **Rollouts.** Every 3 ticks, from the race's state, each move is tried for 3 ticks: keep the
  plan, drop it, or override one of its parts. The policy then drives on for 45 ticks. A try
  scores the distance along the line plus 0.3 a km/h at the end. The best move is kept if it gains
  a unit or more over the plan: its buttons are played, and it is written into the plan where the
  car went during it.
- **Laps.** The next lap at the same place starts from what this one learnt. A lap slower than the
  best so far by more than 0.1 s puts the plan back to the one the best lap left. The race's first
  lap starts from the grid, so it isn't compared.
- **Searching only where it's needed.** A bin is settled once a search there kept the plan. The
  policy then drives through settled bins on one Mednafen with no search, and the others take its
  state when it stops. It searches again where:
  - the plan just changed;
  - the lap lost 0.1 s or more on the best lap over the last 100 units (those bins next lap, and the
    next 10 steps now);
  - or it's that stretch's turn to be checked: 32 units in every 128, a different stretch each lap.
- **Passes** (`--passes`) drive the race again from its start, with the plan the last pass left,
  what is settled, and the best lap's times.

Nothing in it knows a course. Several Mednafens (`--workers`, 8 by default) try the moves side by
side. They stay in step by playing the kept buttons from the same state, and the run stops if any
of them ends up somewhere else.

**Running it.** `tools/race_ml.py build/disc/cce.cue <course> build/ml/<name> --laps 3` learns
the race's first three laps; `--laps 0` drives on to the goal. Use `BOT_MDFN_ARGS="-nothrottle 1"`.

- The first run goes through the menus to Time Attack with the manual gearbox (the car screen's
  choice is 002FC3A7; TYPE A shifts on R up and L down). It saves the first tick of racing as
  start.state.
- Each pass writes pass<N>/: buttons.npy, trace.npz, plan.json and log.txt. A pass that reaches
  the goal also writes ghost.bin, the 12,288 bytes from 00200000.
- Time, with 8 workers on a busy PC (other projects' Mednafens and a game running): searching
  every step, Three Seven's 8 laps took 33 minutes. Searching only where it's needed, 15 minutes,
  for the same race time (2'24"33). The first lap is searched throughout (4.5 minutes); later laps
  took about a minute each, half their ticks driven with no search.

**Three Seven, manual gearbox.**

| Run | Laps |
|---|---|
| The driver alone | 20.0 s |
| Rollouts, no plan | 18.20 s, then 20.90 s (the driver never left 3rd: its upshift was set above what 3rd reaches, since fixed) |
| Rollouts with the plan, 3 laps | 18.00, 17.93, 17.83 s |
| A second pass (pass1), the whole race | 17.83, 17.97, 17.93, 18.00, 18.20, 18.33, 17.97, 18.13 s: 2'24"37 for the 8 laps |

For comparison: the user's laps were 17.93-18.07 s, Sega's ghost 19.00 s, and the cart bot about
19.1 s. The plan kept growing over the whole-race pass, and the laps in the middle got slower; the
best-lap rule and the margin were added after it.

Without being shown, the first run found the user's turn 3 technique: brake, then down two gears
to 1st while turned in, then back up. The user's lap (above) goes from 4th to 1st and back to 3rd
there.

**Dinosaur Canyon, manual gearbox, first run (3 laps learnt to 2).** The same command with no
change for the course: a first lap of 61.80 s from the standing start, then a flying lap of 53.60 s.
The cart bot managed 58.1 s and its optimizer 62.5 s; Sega's ghost does 50.0 s.

**The ghost plays.** pass1/ghost.bin (2,725 bytes of recording) went onto a disc copy as
CS0_GST.PAD (tools/ghost_put.py), and tools/ghost_trace.py played it as the developers' replay.
The game drove the same race: laps of 17.97, 17.93, 18.00, 18.20, 18.33, 17.97 and 18.13 s, each
the learner's own. The replay maps the buttons through the save's KEY CONFIG, and this ghost was
made with TYPE A.

**Arcade (`--mode arcade`).** The same learner, from 40th on the grid, with three changes:

- It reads the cars near the player too (the drone table, slots 10-29), and searches, rather than
  drives on, whenever one is within 45 units ahead, 8 behind or beside, and 12 across.
- A race that ends other than at the goal (race state 3) means the time ran out, and a try that
  gets there scores worst.
- Laps aren't compared for going back to an earlier plan, since the traffic makes them differ.

In both modes it also searches when the car slides past 4,000 on the slip angle: the first Arcade
pass drove on through a spin into the wall at a settled stretch.

**Three Seven, Arcade NORMAL, automatic (the defaults, as #13's reporter played).**

| Pass | Laps (s) | Place after each lap | Finish |
|---|---|---|---|
| 1 | 18.53, 20.00, 18.40, 19.17, 18.77, 25.50 (the spin), 18.73, 18.30 | 23, 15, 8, 5, 2, 5, 3, 3 | 3rd |
| 2, with pass 1's plan | 18.03, 18.13, 18.47, 17.97, 18.00, 18.23, 18.57, 18.57 | 23, 11, 5, 2, 1, 1, 1, 1 | **1st**, 2'25"97 |

Each pass took about 24 minutes. The traffic keeps it searching: about four fifths of the ticks.

**The cart plays it.** `tools/bot_run.py build/disc_bot/cce.cue <out> 16200 --script race:0:0,stop
--buttons build/ml/t7_arcade/pass1/buttons.npy` has the cart bot play the race's buttons blind.

- It ran on the bot disc and mednafen_cart.exe, with the bot's code in the cart.
- The car was in the same place as in the learner's race on all 4,379 ticks, and won the same way.
- The bot puts its buttons straight into the raw pad data, and they reach the game a tick earlier
  than Mednafen's pad does. So the learner's word for its tick i goes in at the bot's tick i + 2 (the
  bot counts from 1), which is bot_run's default.
- The race's tick counter at 06019182 is the plain disc's. The bot disc's kernel is laid out
  differently, and the learner's ticks there ran 8 frames each.

**The other courses, in order, as #13 (in progress, 2026-11-29).** `--before 0:<Three Seven's
buttons> 1@38:<Dinosaur Canyon's> ...` plays the earlier wins from boot, through the results, name
entry and REPLAY?, and learns the next race from where they leave the game. After the Three Seven
win, Dinosaur Canyon starts with the same clock (73 s) and the course-won bit 002FC087 set.

Dinosaur Canyon, Arcade, automatic: not won yet. What it showed:

- **The clock decides it.** A standing start from 20th, 73 s on the clock, and 13 s at each of three
  checkpoints a lap. Four laps must fit in about 216 s. The best runs timed out in the last lap, in
  5th or 6th place, with laps of about 53 s after a first lap of 57-61 s.
- **The standing start.** With the gas held through the countdown the car leaves at 8,160 rpm and
  spins its wheels: 6 km/h a second in. The countdown is a word at 060520BA, the ticks to GO. The
  gas from 38 ticks out (about 6,400 rpm at GO) was best, 61 units further on 10 s later, and up to
  3.5 s better over the first lap with the learning. Past about 7,400 rpm the wheels spin again.
  `--launch 38` does it, and so does the cart bot from its replay's launch word. On Dinosaur Canyon
  the two matched on all of 300 ticks.
- **Crashes.** The CPU car's line here was recorded at about 210 km/h, so the driver had no corners
  to slow for, and the rollouts' policy spun where a corner needed braking. Since then:
  - a crash with no car close caps the speed of the bins the car came in through, 10 km/h under
    what it did, and drops the plan's pedals there;
  - tries of 12 ticks of brake or coast are made, of which a step is kept;
  - a wide slide at a try's end costs it;
  - under 80 km/h it always searches, and the plan's brake doesn't apply. Before that, a car
    stopped against a wall sat in a bin whose plan held the brake until the time ran out.
- **Learnt lines** (`--relearn-line`): after a pass, its fastest flying lap becomes the line and
  its speeds the driver's targets.
- **Time Attack** with the automatic, as training for Arcade:
  - The first pass ran 57.97, 52.37, 56.07 and 52.27 s.
  - The second pass, on its learnt line, ran 58.43, then 52.03 s.
  - The slow part is the canyon, 45-80% of the lap at 177-245 km/h, after a scrape on the wall
    going in at 313 km/h.

## Seeded from a player's lap (2026-11-30)

The learner corrects a driver written by hand. A player's lap, given as `--line`, told it only
where to drive and how fast. On Dinosaur Canyon, Arcade, it then finished 2nd at best, losing 2-3 s
a lap in two corners late in the lap (78% and 92%). The user starts a slide there about a second
before the corner, and a 2 s search never finds that. Now the player's buttons are the driver.

**tools/human_seed.py** turns a player's Time Attack race into a seed:

1. It puts the race's recording on a disc copy as the course's developer ghost and plays it as the
   developers' replay on a fast link, with the player's home: their save holds the KEY CONFIG the
   buttons go through. On each tick it logs the car and the pad word the replay gives the race
   (060540F4). Those words match the recording's own stream on every tick.
2. It drives the race again from the learner's own start (`to_race`), the buttons put in the
   learner's layout, and compares.
3. It writes `<course>_seed.csv`: the player's fastest flying lap, a point a tick, with the racing
   line's columns, then the buttons in the learner's layout, the gear picked and the car's yaw.

The recording's pad stream, from +20: an entry is a tag byte (bit 7 clear) whose bits say which of
the tick's input bytes change. One byte follows for each set bit, in order from bit 0: bit 4 is the
pad word's high byte (A, B, C, START and the d-pad), bit 5 its low byte (R, X, Y, Z, L). Then come
count bytes (bit 7 set) if the input holds for more ticks: the entry lasts 2 ticks plus the sum of
their low 7 bits, each 0xFF counting 128.

The player's buttons go to the race two ticks after the car state the driver sees. Mednafen's pad
reaches the race a tick late (LAG in human_seed.py).

**The seeded driver** (`--seed`, Driver.seeded). At the point of the seed nearest the car it
presses the seed's pedals and steering, and shifts to the seed's gear. Where the car is well off
what the seed's car did, it drives itself:

- It steers towards the line while the car points more than 1,200 (65536ths of a turn) off where
  the seed's car pointed, both measured against the same aim, so the seed's own slides aren't
  errors.
- It holds the gas or the brake while the car is 25 km/h slower or faster than the seed there.
- It shifts on the revs while the car is 40 km/h off the seed's speed: the grid, or after a crash.

The search and the plan work as before, on top of the seed. Dropping the plan goes back to the
seed. Speed caps from crashes don't slow a seeded driver.

**What it took to drive the player's race exactly.** On Dinosaur Canyon the user drove manual on
an H gate (gear buttons Y, B, Z, C), the gas on R and the brake on L. From the learner's start, the
player's buttons now drive the player's race tick for tick: 51.90, 45.97 and 45.43 s, the car
within 0.0 units on all 5,677 ticks. Two things stood in the way:

- **The launch.** The user holds the gas and the brake together from 30 ticks before GO and lets the
  brake go on GO: 40 km/h 13 ticks after GO. The learner's start with the gas alone from 29 ticks
  out reached 14. `--launch 30b` does it (`b`: the brake with the gas). On Dinosaur Canyon's
  Arcade grid after Three Seven, 38b gave 52 km/h 15 ticks after GO and 110 km/h after 30,
  against 19 and 35 with the old `--launch 38`. 34b to 42b all came within 2 km/h of each other;
  45b and up bog down.
- **The gears.** The user drops from 4th to 1st in one tick to start a slide. TYPE A's shift
  buttons take four ticks for that, and the car slows more on the way: from the learner's start
  in TYPE A, the race parted from the player's at that first drop (tick 838) and crashed later.
  `--gearbox h` is manual with an H gate in the learner's layout: TYPE A's pedals and steering,
  1st to 4th on X, Y, Z and R. It's put into P1's KEY CONFIG (0605273C, from +0x14) at the race's
  first tick (race_ml.H_GATE_CONFIG).

A race reached through the menus with no button held gets a longer countdown in recorded ticks:
GO at the recording's tick 191, against 171 in the player's race and in its replay. The learner's
start, with the gas held from the race's start, gives 171.

**Results, Dinosaur Canyon.**

- Time Attack, the seed alone with no search (`--no-search`), H gate, launch 30b: 51.60 s, then
  45.97, 46.10 and 46.30 s. The player did 45.43-45.97. Every tenth of the lap came within 0.4 s of
  the player's. The search alone had managed 53.6 s laps with the manual gearbox.
- Arcade after the Three Seven win, the seed alone, H gate, launch 38b: **1st**, 193.0 s. It was
  2nd after the first lap from 20th on the grid and led from lap 2: laps of 51.20, 46.27, 47.87 and
  47.70 s, four crashes, no search (build/ml/campaign/dino_seed_h_plain).

**For the Saturn.** Buttons learnt with `--gearbox h` need H_GATE_CONFIG in P1's KEY CONFIG when
the race starts, so the cart bot must put it there before playing them. A race recording made with
it replays only with that layout in the save.

## Determinism (2026-11-27)

A race is a fixed function of the buttons pressed on each of its ticks, counted from the moment
racing begins. On Three Seven, a driven race's buttons were replayed blind:

| Replay | Player's car | The 39 CPU cars |
|---|---|---|
| the same timing | the same on all 2278 ticks | the same on all 2278 ticks |
| the race starting 37 ticks later | the same | the same |
| Mednafen's timing calibrated to a real Saturn (tools/vdp1_lap.py's costs, both caches) | the same on all 2271 ticks | differ on 1 tick (88), then the same |

So nothing in the race takes a seed from the clock. It isn't thrown off by how long the loads take,
or by the CPUs' and VDP1's timing either, at least in Mednafen. Blind replay of a whole race is in
reach. That means a race's buttons can be worked out offline, in Mednafen, and played on the Saturn
from the cart.

The test that settles it for the real Saturn: replay a race recorded in Mednafen and compare the
results screen. It prints the total time and best lap to the hundredth.

## Status (2026-11-27)

- **Three Seven, Arcade Normal, automatic: 2nd from 40th.**
  - Laps take 19.2-20.3 s, against the leading CPU car's 20.5 s. The best lap is 0'19"02, the
    total 2'35"15.
  - The time goes in traffic and in the bends where the car runs wide.
- **Not done yet:**
  - the other four courses' lines;
  - passing that pays;
  - name entry;
  - the full script (every course in turn, the staff roll, Grand Prix);
  - the cart's bus setup on a real Saturn. Games set the A-bus for the extended RAM cart, and
    Mednafen doesn't need it, so check that against Sega's notes when the cart arrives.
