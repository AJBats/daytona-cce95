# Disk space

Everything Daytona, all worktrees included, stays under 50 GB on Alan's PC (`C:\Users\albat\Projects\daytona`).

What grew it from 28 to 43 GB between 22 and 25 December 2026 was not the builds: one built again into the same folder
takes no more room, and a disc of its own is 35 MB, its audio tracks being hard links to the rips. It was the output of
single tests, 11 GB in three days, each in a new folder under `build/` that nothing ever cleared, and once a crashed
emulator's log, 8.6 GB.

## Where things go

| What | Where | How long it stays |
|---|---|---|
| A test's output: pictures, memory dumps, recordings, its emulator's home | `build/scratch/NAME` | 3 days after its last write; sooner, oldest first, if all of them together pass 5 GB |
| The current disc | `build/disc` | until the next build writes over it |
| A second disc, to compare | `make disc DISC_OUT=build/disc_NAME FILES=build/cce_files_NAME` | 2 days; build it again from its commit |
| What slow build steps made, for every worktree | the main folder's `build/steps` (`tools/cached.py`) | 14 days after its last use; sooner, unused longest first, if all of it passes 1 GB |
| A result worth keeping | the numbers in `docs/`, a small file elsewhere under `build/` | for good |

A file called `KEEP` in a scratch folder or a disc's folder holds it. Nothing outside these places is ever cleared.

## The tools

- `tools/housekeep.py` clears by the rules above. `make disc` runs it, at most once an hour; `--dry-run` says what would
  go. It removes nothing unless the main folder has a file `build/housekeep.on`. Its tests: `tools/test_housekeep.py`.
- `tools/disk_cap.py` counts what is really used, a file with several names once. `make disc`, `hw.py record` and every
  emulator started by `tools/bot_med.py` check it first: they stop at 45 GB in all, or in a worktree that uses 3 GB of
  its own.
- `tools/logcap.py` stops an emulator whose log passes 50 MB.
- An emulator's home made by `tools/bot_med.py` has links to the BIOS files, not copies.
