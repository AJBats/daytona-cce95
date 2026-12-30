# How many emulators run at once

Tests' emulators run on Prime, the testing PC (docs/prime.md). `tools/emulators.py` starts none on this PC, unless `ONPRIME=here` is in
the environment, for a run that Alan has said yes to. The rest of this page is for those.

At most 8 for all of Daytona's worktrees together and 3 for one worktree, so that the PC stays usable while several
threads test. `tools/emulators.py` counts them, and the tools that start a Mednafen (`bot_med.py`, `cpu_med.py`,
`vdp1_lap.py`, `soundlab.py`, `corner_lab.py`, and all that use these) go through it. There is nothing to do for a tool
built on one of them.

- A start with no room waits, in turn, and prints who holds the room once a minute. It waits 30 minutes at most, then
  starts all the same: no test fails for this. A time limit around a test has to allow for the wait.
- A tool that needs two at once, such as a linked race, asks for both before it starts the first, and gets both together
  or waits holding neither:

      with emulators.together(2, 'link race'):
          a, b = Mednafen(...), Mednafen(...)

  Without that the second starts at once if the same thread started both, and waits by itself if another thread did.
- A time limit around an emulator is `emulators.patience(seconds)`: three times as long on Prime, where many share the processor.
  `emulators.ready(proc, folder)` waits until one just started takes commands.
- An emulator counts while its process runs. One whose tool died is counted until it ends.
- A window a person plays in isn't counted: `emulators.start(..., played=True)`.
- `python tools/emulators.py` shows who holds the room and who waits.
- A new tool that starts a Mednafen of its own calls `emulators.start(args, name, ...)` instead of `subprocess.Popen(args, ...)`.

A worktree counts from the day its branch has this. Tomb Raider's emulators and Shining the Holy Ark's aren't counted.
The list is `build/emulators.json` in the main checkout. Tests: `tools/test_emulators.py`, part of `make test`.
