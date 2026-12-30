# Disk space

Everything Daytona, all worktrees included, stays under 50 GB on Alan's PC (the folder that holds this checkout). What a
build or a test can make again clears itself, so nobody has to be asked, and nobody has to remember.

Builds are not what fills the disk: one built again into the same folder takes no more room, and a disc of its own is
35 MB, its audio tracks being hard links to the rips. Tests are: memory dumps, pictures, recordings, states. From 25 to
28 December 2026 they left 10.4 GB, and 9 GB of it had not been written to for over 12 hours.

## The main folder stays on main

`DaytonaDecompV2` is where finished work comes together, and where Alan pushes to GitHub from. It stays on `main`, with
nothing uncommitted in it. Work goes on in a worktree beside it (`git worktree add ../DaytonaDecompV2-NAME -b NAME main`)
and is merged into `main` when it is finished. Only Alan pushes.

`tools/mednafen` there shows as changed: every worktree's emulator is built from its branch `link`, which is newer than
the commit `main` names. Don't commit that until `link` is on the emulator's GitHub, or a fresh clone can't fetch it.

## What goes by itself

`tools/housekeep.py` looks at the whole `build/` folder of every checkout, wherever in it a tool put something.

| What | When |
|---|---|
| Raw output: all but scripts, sources, logs and tables | 12 hours after the last write in its folder (`build/NAME`, `build/scratch/NAME`); 3 hours while Daytona is over 40 GB or the worktree over 2 GB |
| All of `build/scratch/NAME` but its scripts and `.md` files | 3 days after its last write |
| A second disc, `build/disc_NAME`, and its `build/cce_files_NAME` | as raw output: build it again from its commit |
| What slow build steps made, the main folder's `build/steps` (`tools/cached.py`) | 14 days after its last use; sooner, unused longest first, if all of it passes 1 GB |

## What stays

- What `make` writes and builds from (`PRODUCTS` in the tool), `build/disc` and `build/bot` among it, and Mednafen's homes
  in `build/mednafen_*` with their saves. In the main folder `build/proof` too (`docs/driving_proof.md`).
- Scripts, sources, logs and tables outside `build/scratch`, up to 1 MB each. Past 20 MB in one folder, only the scripts.
- Files and folders whose name starts with `alan` or `user`: put their states and recordings under such a name.
- What the real Saturn showed, until its question is answered (below): the pictures and recordings `tools/hw.py` saves,
  which it lists in a `FROM_SATURN.txt` beside them, every `.mkv`, and any file or folder with the word `hw` or `saturn`
  in its name. Give a copy or a cut of one such a name.
- What was there before the cleanup was switched on, 25 December 2026, 19:00.
- A folder a running program names, and a file that is open.

## To keep something

Put a file `KEEP` in its folder (`build/NAME` or `build/scratch/NAME`), first line `until 2027-01-31: why`. It holds
14 days at most from when it was written; without a date, 7. One that says `until 2027-01-31: Alan's, why` holds to its
date: a disc or a state Alan is still to look at gets one. A result is better kept as numbers in `docs/`.

## When a test is finished

    .venv/Scripts/python.exe tools/housekeep.py done build/scratch/NAME

clears its raw output at once. That is the last step of every test.

## When a recording of the Saturn has answered its question

A recording is kept only until it has answered what it was made for (Alan, 28 December 2026). Write the result in `docs/`
or `OPEN_ISSUES.md`, then

    .venv/Scripts/python.exe tools/housekeep.py answered build/scratch/NAME --result docs/FILE.md

deletes it, whatever its age. It never goes by itself: until then every build and emulator start in its checkout names it.

## The tools

- `tools/housekeep.py` runs in the background, at most once an hour, whenever a disc is built or an emulator started by
  `tools/bot_med.py`. One checkout with this version clears for all of them. `--dry-run` says what would go,
  `build/housekeep.log` in the main folder what went. It removes nothing unless the main folder has a file
  `build/housekeep.on`. Its tests: `tools/test_housekeep.py`.
- `tools/disk_cap.py` counts what is really used, a file with several names once. `make disc`, `hw.py record` and every
  emulator started by `tools/bot_med.py` check it first. At 45 GB in all, or 3 GB in one worktree, it clears first,
  counts again, and stops only if that made no room.
- `tools/logcap.py` stops an emulator whose log passes 50 MB.
- An emulator's home made by `tools/bot_med.py` has links to the BIOS files, not copies.
