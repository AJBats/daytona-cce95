# The race program from source

saturn-daytona-cce-re's `ultimate` branch holds our RACE.BIN as source: CCE's program with all of
patches/*.patch's changes to it, building the same bytes (its docs/ultimate.md). A build of it can have
its functions anywhere past 0602980F.

    make disc RACE=<race.bin>       a build of tools/build_race.py there, with its .elf beside it

makes build/disc_race with that race program in place of the patched one. What else names addresses in
the race program takes them from the .elf (tools/race_syms.py): src/attract.c, src/vdp1x.c,
src/race_block.s, the attract's switch blocks (tools/title_convert.py), the KEY CONFIG page's defaults
(tools/options_keys.py) and the word in DAYTONA/0 that patches/attract_load.s puts there. Without RACE=
they are the addresses in the patched RACE.BIN and the disc is as before.

tools/cave_check.py leaves RACE.BIN out of such a build; tools/check_moves.py in the other repo checks
it. tools/race_compare.py plays two discs side by side in Mednafen and compares the races tick for tick.

Not converted: the tools that watch or poke a running race by address (ghost_trace.py, hotpatch.py,
soundlab.py), and `make disc` with PROBE, STAFF_ROLL, AUTOTEST or another MUSIC, whose race patches
aren't in the source yet.
