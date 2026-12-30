# Long tests run on Prime

Prime is the testing PC. One emulator plays the game there exactly as here (below), so the long emulator runs go there
and this PC stays free. Builds, the real Saturn and every window a person plays in stay here.

There is nothing to do for it. These tools send themselves, wait, and put their results where they would have put them here:

| Tool | Sent |
|---|---|
| `cpu_trace.py run`, `cpu_prof.py run`, `replay_run.py run` and `record`, `vdp1_race.py run`, `draw_check.py capture` | always |
| `files_test.py walk`, `ghost_check.py` (`make test-long`), `bot_run.py`, `bot_lines.py`, `vdp1_lap.py` | always |
| `same_race.py`, `race_compare.py`, `same_pc.py run --link` | with two places, for two emulators at once |
| `race_ml.py`, `bot_opt.py` | never by themselves: Prime ends a job after 2 hours, and they can take longer |
| `soundlab.py`, `corner_lab.py`, `attract_record.py`, `attract_vis.py`, `ghost_trace.py`, `human_seed.py` | never by themselves: they are for a window here, or need Daytona USA's disc or a player's save |

Any other script of the checkout, one in `build/scratch` too, goes there with

    .venv/Scripts/python.exe tools/onprime.py [--places 2] [--with FILE] build/scratch/NAME/my_test.py ARGS

`--with` names a file it reads that isn't in its arguments; `--places` how many emulators it runs at once.

## Which PC ran it

The last line of every run says so, and `build/onprime.log` keeps it:

    onprime: ran on Prime: tools/ghost_check.py ...: exit 0; job 150, waited 2 s, ran 340 s, at most 862 MB; 19 files brought back
    onprime: ran on THIS-PC, not on Prime (Prime is off): tools/ghost_check.py ...: exit 0

It runs here instead when Prime is off, has had no place for it for 10 minutes, can't run the job, or lacked a file, and when it is
to write to a folder outside the checkout. Here it waits for room as before (docs/emulators.md). A test that fails on Prime
has failed: it isn't run again. One that Prime stopped at a limit (exit code 76: 2 hours, disk, memory) has no result, and isn't
run again either.

When only the wait here stops and the job goes on there, its result is collected as soon as it is there.

`ONPRIME=no` in the environment runs a test here, `ONPRIME=only` never does, `ONPRIME_WAIT=30` waits longer for a place.

## What is different there

- **Time.** Prime runs up to 16 emulators, for Tomb Raider and Shining the Holy Ark too. When it is full, each takes about
  2.3 times as long as alone. A time limit in a tool goes through `emulators.patience`, which makes it three times as long there.
  It starts with the emulator, so the wait for a place is never in it. Times inside the game are the emulated Saturn's: they are the same.
- **An empty backup RAM.** Each run starts with fresh saves and settings, where `build/mednafen_bot_home` here keeps them from
  run to run. `BOT_HOME=FOLDER` sends that home along.
- **Python 3.10**, with numpy and Pillow and nothing else. A tool that goes there can't use newer syntax or `capstone`.
- **No joysticks.** Windows' DirectInput crashes in Prime's background account, so Prime puts a stand-in beside our emulators.
  All of our Mednafens start with it.

## What it sends

The tools, `src`, the built programs' labels, the emulators, and what the arguments name. Prime keeps files by their content:
the audio tracks (0.7 GB) went there once, and a new build sends its track 1, 36 MB. Daytona's share of its disk is 3 GB.
Another emulator build than those listed in `tools/onprime.py` goes along when `CPU_MED_EXE` or `LINK_MED_EXE` names it.

Where its shared folder is stays out of the repository: `~/.saturn-rig.json` says it (`tools/homerig.py` shows how), or `PRIME_SHARE`
in the environment. Without either, the tests run here.

`prime.py` in that folder describes its queue and limits, and `prime.py status` shows who is running. The
other projects' jobs and files there aren't ours to touch, nor is the tool.

## The same as here

Checked on 2026-12-29, the same presses on the same frames from power-on on both PCs, with the same emulators and disc:

| Emulator | What was compared | Result |
|---|---|---|
| `mednafen_gcc494` | 15 steps from boot to frame 7660, in an Arcade race: cycle count, both RAMs, VDP1 and VDP2 memory, colours, sound RAM, picture | the same in everything |
| `mednafen_cart`, `mednafen_ml` | the same, 11 steps to frame 6460 | the same in everything |
| `mednafen_sat2`, the calibrated one | a CPU trace of 200 ticks | the same file, byte for byte |
| `mednafen_link`, two on a cable | 7 steps to frame 6128, in a linked race | the same up to the race; in it, see below |

A linked pair doesn't play the same twice on one PC either: when a character crosses the cable hangs on how the two processes happen
to run. Three runs here differed from each other in the race just as the one on Prime did: in high RAM, the cycle count and
the characters on the cable, never in the other memories or the picture. So nothing says Prime plays it differently, but a
linked run can't show that it plays it the same. `same_race.py` and `race_compare.py` run two emulators without a cable.

`make test-long` passed there too.

Again after a new emulator, or when something was changed on Prime:

    ONPRIME=no   .venv/Scripts/python.exe tools/same_pc.py run build/disc/cce.cue here
    ONPRIME=only .venv/Scripts/python.exe tools/same_pc.py run build/disc/cce.cue prime
    .venv/Scripts/python.exe tools/same_pc.py compare build/scratch/same_pc/here.json build/scratch/same_pc/prime.json

with `--exe cart` or `--exe ml` for those emulators, and `--link` for a linked pair, which differs in the race anyway. For the calibrated one, the same
`cpu_trace.py run` on both, and compare the two `.bin` files in `build/cpu_trace`.
