# The main program's source

`src/main` is the main program (DAYTONA/0: it stays in memory, loads the other programs and has what they share) as
source: Circuit Edition's, disassembled, with our changes written into it. `make disc` builds it (`make main` builds it
alone, to build/main/main.bin) and puts it on the disc; nothing of CCE's file is used.

It is laid out as src/race is (docs/race_source.md). What differs:

- **Nothing has moved yet.** The build is the same, byte for byte, as the patched DAYTONA/0 before it (SHA-1
  7c6a8611b09bb3b19c40e3a72a9938cf12e7fe24). So our changes still stand where the patches had room for them.
- **The other programs find it by label.** They write `main_<label>` for what they call and read here, and the
  linker has the address from this program's build (tools/main_syms.py). C code and the code our tools
  assemble write `MAIN_<label>`. So this program is built first.
- **ENDING.BIN is still CCE's file,** and knows this program by number. Until it is source too, a disc whose main
  program has moved can't show the staff roll.
- **It can grow by 5,598 bytes.** The word straight after it (program_number) is the number of the program that runs, and goes
  with its end; 0601B000 is where the race builds its drawing lists.
- **tools/disasm_prog.py made the first version** (docs/program_maps.md says how good its maps are). The names come from
  reading the code, none from an older map. The first line of each file says what the code does. Where the
  library is Sega's, the note gives Sega's name for the routine if what it does and gives back shows which it is; "a guess" marks the rest.
- **52 bytes have no explanation**, at the end of unused_block_free (06013CEC). Every other byte is code reached from the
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
| logo_skip | any button hurries the logos (BKUP.BIN calls it) | main/hurry_logos.s |
| save_ext | packs and unpacks the records file's extra bytes for the other programs | load/ext_pack.s, load/ext_unpack.s |

The test tools that drive an emulator (tools/race_ml.py, drag.py, soundlab.py, bot_run.py, human_seed.py, race_compare.py) still
have this program's addresses as numbers.
