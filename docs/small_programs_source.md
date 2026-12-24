# The sources of the name entry, the backup memory check and the two-player result

| Source | On the disc | What it is | SHA-1, before our tools add their pictures and save names |
|---|---|---|---|
| `src/name` | DAYTONA/NAME.BIN | the initials for a record, the records list after a race, and the question if the replay should run | 254f77f34de9bfe097f20ee5ad6ae49cbad00500 |
| `src/backup` | DAYTONA/BKUP.BIN | the first program after the main one: checks the backup memory, loads or makes the save | 210bc39676c7a90f59827b020c40ccf1dde33b9b |
| `src/result2p` | DAYTONA/RESULT2P.BIN | the winner and the loser after a two-player race, with its pictures in the same file | d232f7f43c19755848470164c9512c5d4f8218e5 |

They are Circuit Edition's, disassembled, with our changes written into them, laid out as src/race is
(docs/race_source.md). `make disc` builds them (`make name`, `make backup` and `make result2p` build one alone) and nothing of
CCE's three files is used. tools/disasm_prog.py made the first versions and docs/program_maps.md says how good its maps are.

- **Nothing has moved yet.** The builds are the same, byte for byte, as CCE's files with our patches in.
- **They find the main program by label** (`main_<label>`), as the race and the menu do. Our tools find things in them by
  label too (tools/prog_syms.py).
- **Names** come from reading the code, none from an older map. A function that is the same, instruction for instruction, as one in the race
  or the menu has its name. Every function in use has a name. The unused ones, most of each program, are the
  drawing and matrix library every program carries; they say so, or start with `unused_`.
- **104 bytes of NAME.BIN have no explanation** (0602DFA8-0602E00F): two tables of 52 bytes that nothing in any of the
  game's programs points to. Every other byte of the three is accounted for.
- **RESULT2P.BIN's code ends at 06031D2B.** The rest is its pictures, and the tables that lead to them. Its
  variables stand straight after the file, and our own code at 0609B000 after those (tools/name_pictures.py), so there is
  a limit to how much it can grow.

## Where each patch went

| Change | What it does | Where |
|---|---|---|
| attract_save_name, attract_save_bkup | the attract choice in the save | save/pack_options.s in both, and the unpacking beside it |
| save_ext_name, save_ext_bkup | the records file's extra bytes | save/pack_unlocks.s in both, and the unpacking |
| logo_skip_bkup | any button hurries the logos | src/backup: check/check_frame.s, fade/fade_step.s |
| original_music | '95 music by default in a new save | the options' defaults in both |
| name_pictures | our pictures of the cars on DUSA's body | src/name/name/load_car_picture.s |
| result2p_pictures | the same, in the two-player result | src/result2p/result/result_setup.s |

NAME.BIN never loads a save, so its unpacking is code nothing calls.
