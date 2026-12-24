# The menu's source

`src/menu` is the menu program (DAYTONA/SLCT.BIN: the main menu, course, car and gearbox select, Options, Records)
as source: Circuit Edition's, disassembled, with our changes written into it. `make disc` builds it (`make menu`
builds it alone, to build/menu/menu.bin) and puts it on the disc; nothing of CCE's SLCT.BIN is used.

It is laid out as src/race is (docs/race_source.md): menu.s lists the files in order, a file holds a function or a block
of data, `== Ultimate: <change> ==` marks our changes. What differs:

- **Nothing has moved yet.** The build is the same, byte for byte, as the patched SLCT.BIN before it (SHA-1
  6f138ad9b588ce4996d21e7c3d47646b94327ebc, before tools/save_name.py puts the release's save names in). So our changes
  still jump to where the patches had room for them.
- **tools/disasm_prog.py made the first version** (docs/program_maps.md says how good its maps are). Most functions
  still have an address for a name, FUN_. The names there are come from functions that are the same, instruction for
  instruction, as a named one in the race program.
- **More than half of the functions are never used:** the menu carries the same drawing and matrix code as the race
  and calls little of it. Their files say so, or their names start with `unused_`.

## Where each patch went

| Change | What it does |
|---|---|
| attract_menu | Options > Sound > ATTRACT: ORIGINAL or CCE |
| attract_save_slct | keeps the attract choice in the save |
| bgm_menu | the BGM list with the '95 songs |
| car_pictures | car select shows a car on DUSA's body, in the livery of the gearbox under the cursor |
| menu_title | DUSA's title on the menu's press-start page |
| original_music | '95 music by default in a new save (NAME.BIN and BKUP.BIN still have it as a patch) |
| save_ext_slct | the records file's extra bytes |
| start_latch | Start confirms one step per press |
| steering_menu | Options > Key config: STEERING, and EDIT for TYPE E |

`grep -rl "Ultimate: car_pictures" src/menu` lists a change's files; its notes are at the top of the first.
