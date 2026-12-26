# The main program's source

`src/main` is the main program (DAYTONA/0: it stays in memory, loads the other programs and has what they share) as
source: Circuit Edition's, disassembled, with our changes written into it. `make disc` builds it (`make main` builds it
alone, to build/main/main.bin) and puts it on the disc; nothing of CCE's file is used.

It is laid out as src/race is (docs/race_source.md). What differs:

- **It was the same, byte for byte, as the patched DAYTONA/0 when it became source** (SHA-1
  7c6a8611b09bb3b19c40e3a72a9938cf12e7fe24). Since then our code has files of its own instead of code caves: CCE's exception
  message is back where the logos' hurry was (that is in src/backup now, the only program that uses it), and
  what was left of two routines nothing calls is gone. Their places stay in the files' first lines, for tools/byte_march.py.
- **Three blocks our tools add** (tools/vdp1x.py, race_block.py and crash.py) stand in blank space CCE's file has
  in asm/DAT_06013D20.s, at labels: vdp1x_block, race_block and crash_screen.
- **Two words are addresses in the race program:** attract_file_name_at and race_goes_on_at. tools/race_syms.py puts them right on the disc.
- **The other programs find it by label.** They write `main_<label>` for what they call and read here, and the
  linker has the address from this program's build (tools/main_syms.py). C code and the code our tools
  assemble write `MAIN_<label>`. So this program is built first.
- **It can grow by 8,622 bytes**, 06018E52 to 0601AFFF. The word straight after it (program_number) is the number of the program that runs, and goes
  with its end; 0601B000 is where the race builds its drawing lists.
- **tools/disasm_prog.py made the first version** (docs/program_maps.md says how good its maps are). The names come from
  reading the code, none from an older map. The first line of each file says what the code does. Where the
  library is Sega's, the note gives Sega's name for the routine if what it does and gives back shows which it is; "a guess" marks the rest.
- **The code nothing can reach is out:** 51 functions, in `src/unused/main` (tools/dead_code.py). The `unused_` ones left belong to
  the link cable or the modem, or have constants beside them that other code reads.
- **52 bytes of CCE's have no explanation**, at the end of unused_block_free (06013CEC), in src/unused now. Every other byte is code reached from the
  start of its function, a constant, a table, filler, or data something points at.

The folders: main (the loop, the interrupts, what runs next), load (files), program (which program follows which),
tasks, pads, padport (the pads through the SMPC), sound, text, screen, dma, timer, slave (the second CPU), link (the
link cable and the modem), cdblock, cdrequest and gfs (Sega's CD and file library), runtime (the compiler's helpers and
the interrupt table). asm holds data without a name.

## Where each patch went

| Change | What it does | Where |
|---|---|---|
| attract_load | loads the attract that Options chose | load/load_attract_half.s |
| crash | loads the crash screen at boot | main/main.s, main/init_and_load_crash_screen.s |
| save_ext | packs and unpacks the records file's extra bytes for the other programs | load/ext_pack.s, load/ext_unpack.s |

The test tools that drive an emulator (tools/race_ml.py, drag.py, bot_run.py, human_seed.py) go by the labels of the build in
build/, so the disc has to be that build's. tools/soundlab.py still has numbers.

`make disc PROBE=1` adds main/vdp1_late.s, a test that stands at the program's end.

## The files the game can find

The file library copies the folder DAYTONA into a table (DISC_DIRECTORY, 002FD780 to the end of work RAM low): 432 entries of 24
bytes, 254 of them used on 2026-12-25, the folder's own two among them. CCE's held 256, from 002FE800. A file past the table isn't
found, and the game goes back to the console's menu, so tools/mkdisc.py refuses such a disc. The save's extra part (docs/backup.md)
moved from 002FE7C0 to 002FD740 for it; the save itself is as it was. init_files fills the table, then init_all clears what is
before it. `make disc FULL=1` fills the table to the last entry with empty files, ahead of our own, and
`tools/files_test.py walk build/disc_full/cce.cue` goes through every program with that disc. On
2026-12-25 it did: the attract, the menu's pages, a race on each course, one with two players, the name entry, both results and the
staff roll, with 432 files. The link cable's page came up; a linked race and the XBAND modem were not played.
