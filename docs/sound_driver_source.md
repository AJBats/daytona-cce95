# The sound driver's source

`src/sound` is DAYTONA/SDDRVS.TSK, the program of the Saturn's sound CPU, a 68000: Sega's sound driver with the engine sound
that Circuit Edition's makers added, disassembled, with our changes written into it. `make disc` builds it (`make sound` alone)
and nothing of CCE's file is used. src/sound/sound.s lists the files in order and holds the map of the driver's memory.
`src/sound/bank0` is code of ours that is not in the driver: tools/engine_convert.py puts it in tone bank 0 of the race's
sound files, and it calls the driver by label.

- **The assembler is ours**, tools/m68k_as.py: Python alone, so there is nothing to install. It takes the GNU assembler's
  syntax, and `tools/build_sound.py --check m68k-linux-gnu-` compares the result with what the GNU assembler makes.
- **It was the same, byte for byte, as CCE's** (24,558 bytes, SHA-1 e7e8087e...) before our changes went in, and the same as
  CCE's with our two patches (8b34f72c...) after. Then what the patches had left behind them went out: nops where
  code had been, a table nothing reads any more and the two routines ours replaced. It is 24,432 bytes now (b3a42938...).
- **Every byte is accounted for**, gone through from the first to the last as in the other programs (docs/program_maps.md).
  Nothing calls 28 pieces, among them a whole MIDI input (`unused/`), and nothing reads 130 bytes after pitch_curve_table.
- **Names** come from reading the code and from the Saturn's sound chip, whose registers say what a routine does.
- **It can grow** up to 6F00, where the engine's memory is: about 3.8 KB. The build stops if it goes past.
- **It changes its own code** in two places: patch_main_loop turns parts of the main loop off by the byte at 04E1, and
  patch_midi_channel puts in the MIDI channel by 04E2.

## Where each patch went

| Change | What it does | Where |
|---|---|---|
| engine_interp | the engine's pitch and level between the steps of its tables (docs/engine_sound.md) | engine/engine_pitch_and_level.s, called by engine/step_engines.s and its neighbours |
| tyre_sound_drv | the tyres' slots, kept from the music, and the call to our code in tone bank 0 (docs/tyre_sound.md) | engine/step_engine_and_tyres.s, reserved_slots.s, slot_in_use.s, write_direct_level.s |
| tyre_sound_bank0 | DUSA's tyre sounds, one player | bank0/tyres.s |
| sound_2p_bank0 | the engines and tyres of two players (docs/two_player.md) | bank0/two_player.s |

Each changed place says `== Ultimate: ... ==`.

## The commands

What the main CPU can ask for, 16 bytes at a time from 0700 (send_sound_command in src/main):

| | | | |
|---|---|---|---|
| 1 | starts a song | 10 | up to five parts of the driver off |
| 2 | stops a sequence | 11 | direction, distance and height for the effect that places a sound |
| 3 | pauses it | 12 | a filter of the table |
| 4 | goes on | 13 | nothing |
| 5 | its level, at once or over a time | 14 | whether tempo events in the song count |
| 6 | stops all | 15 | a tempo in proportion to the song's own |
| 7 | its tempo | 16 | the engine sounds, for one player or two |
| 8 | another sound map | 80, 81 | the CD's level and pan |
| 9 | a MIDI message | 82 | the master volume |
| A, B | the volume analyser on, off | 83, 87, 88 | another effect; all its returns from a mixer table; one return's level and pan |
| C | the effects off | 85, 8A, 86 | plays samples from sound memory, changes them, ends them |
| D | everything off, as at the start | 84, 89 | nothing; the hardware tests |
| E | a pan for a whole sequence | | |

All in hexadecimal. Byte 0483, bit 7, is mono.
