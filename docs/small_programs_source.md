# The sources of the name entry, the backup memory check, the two-player result and the staff roll

| Source | On the disc | What it is | SHA-1 when it became source, before our tools add their pictures and save names |
|---|---|---|---|
| `src/name` | DAYTONA/NAME.BIN | the initials for a record, the records list after a race, and the question if the replay should run | 254f77f34de9bfe097f20ee5ad6ae49cbad00500 |
| `src/backup` | DAYTONA/BKUP.BIN | the first program after the main one: checks the backup memory, loads or makes the save | 210bc39676c7a90f59827b020c40ccf1dde33b9b |
| `src/result2p` | DAYTONA/RESULT2P.BIN | the winner and the loser after a two-player race, with its pictures in the same file | d232f7f43c19755848470164c9512c5d4f8218e5 |
| `src/ending` | DAYTONA/ENDING.BIN | the staff roll | 0adbd6e4f1a37d30d06efa1195000d5a192ef3d8 |

They are Circuit Edition's, disassembled, with our changes written into them, laid out as src/race is
(docs/race_source.md). `make disc` builds them (`make name`, `make backup`, `make result2p` and `make ending` build one alone) and nothing of
CCE's four files is used. tools/disasm_prog.py made the first versions and docs/program_maps.md says how good its maps are.

- **They were the same, byte for byte, as CCE's files with our patches in when they became source** (the SHA-1s above).
  Since then what our changes had left of CCE's code behind them is gone from NAME.BIN and BKUP.BIN, and hurry_logos is in
  src/backup instead of the main program.
- **ENDING.BIN has one change of ours,** skip_credits. Its credits are 42 pieces of a map, laid out by credit_pieces.
- **Variables that stand right after a program** (src/backup, src/ending, src/result2p) go with its end: `program_ram`, or
  `program_end` in src/result2p.
- **They find the main program by label** (`main_<label>`), as the race and the menu do. Our tools find things in them by
  label too (tools/prog_syms.py).
- **Names** come from reading the code, none from an older map. A function that is the same, instruction for instruction, as one in the race
  or the menu has its name. Every function in use has a name.
- **The code nothing can reach is out**, in `src/unused/<program>` (tools/dead_code.py): most of each program was the drawing and
  matrix library every program carries. The files left that say they are unused belong to the link cable or the modem, or to
  features cut from the game: a picture of the course before the race, the stereo setting kept in the console.
- **104 bytes of CCE's NAME.BIN have no explanation** (0602DFA8-0602E00F): two tables of 52 bytes that nothing in any of the
  game's programs points to. Every other byte of the four is accounted for.
- **RESULT2P.BIN's code ends before 0602B042.** The rest is its pictures, and the tables that lead to them. Its
  variables stand straight after the program, up to 060920AF, and our own code at 0609B000 after those (tools/name_pictures.py), so there is
  a limit to how much it can grow.

## Where each patch went

| Change | What it does | Where |
|---|---|---|
| attract_save_name, attract_save_bkup | the attract choice in the save | save/pack_options.s in both, and the unpacking beside it |
| save_ext_name, save_ext_bkup | the records file's extra bytes | save/pack_unlocks.s in both, and the unpacking |
| logo_skip, logo_skip_bkup | any button hurries the logos | src/backup: check/hurry_logos.s, called by check/check_frame.s |
| original_music | '95 music by default in a new save | the options' defaults in both |
| skip_credits | START, A or C fades the staff roll out and goes on to the name entry | src/ending: ending/skip_credits.s, called by ending/ending_frame.s |
| name_pictures | our pictures of the cars on DUSA's body | src/name/name/load_car_picture.s |
| result2p_pictures | the same, in the two-player result | src/result2p/result/result_setup.s |

NAME.BIN never loads a save, so its unpacking was code nothing calls, and is in src/unused/name.
