# The driving bot

A player for CCE that runs on the Saturn itself, from the pad, so a test that needs real play
(GitHub #13: winning every course in turn, then the staff roll) can run on a Saturn nobody holds,
and in Mednafen the same way. It wins by driving: no memory writes to laps, places or times.

## Where it lives

- **The 4 MB extended RAM cart, at 02400000.** The disc's own memory has no room: the crash
  screen's 1960 bytes are the only spare stretch that lasts through every program. The cart holds the
  bot's code, the courses' racing lines and the script, and a telemetry ring at 02700000 (1 MB).
- **The loader** (src/bot/loader.c, 80 bytes) takes the crash screen's place on a bot disc:
  patches/crash.s loads CRASH.BIN at boot and calls it. It checks the cart's ID (04FFFFFF reads
  0x5C for the 4 MB cart), loads DAYTONA/BOT.BIN into the cart through the kernel's file load
  (060058B4) and calls the bot's init. Without the cart the game runs as it is.
- **The bot** (src/bot/bot.c) repoints the kernel's pad read (the literal at 0600573C, called
  30 times a second) to its tick, which lets the pad be read and then writes player 1's buttons
  over the record at 060072C4 (held, pressed, repeat, held last frame).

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
