# The menu's source

`src/menu` is the menu program (DAYTONA/SLCT.BIN: the main menu, course, car and gearbox select, Options, Records)
as source: Circuit Edition's, disassembled, with our changes written into it. `make disc` builds it (`make menu`
builds it alone, to build/menu/menu.bin) and puts it on the disc; nothing of CCE's SLCT.BIN is used.

It is laid out as src/race is (docs/race_source.md): menu.s lists the files in order, a file holds a function or a block
of data, `== Ultimate: <change> ==` marks our changes. What differs:

- **It was the same, byte for byte, as the patched SLCT.BIN when it became source** (SHA-1
  6f138ad9b588ce4996d21e7c3d47646b94327ebc, before tools/save_name.py puts the release's save names in). Since then what our
  changes had left of CCE's code behind them, which nothing ran, is gone.
- **Anything can move:** code and tools outside src/menu look up what they need from it by label (tools/menu_syms.py).
  `python3 tools/move_prog.py menu` builds a menu with 392 of its 499 files pushed apart by 4 to 60 bytes that aren't code, and
  `make disc MENU=build/menu_moved/menu.bin` makes a disc with it: if an address in the source were wrong, it would show there.
- **tools/disasm_prog.py made the first version** (docs/program_maps.md says how good its maps are). The functions the
  menu uses then got names from reading their code; the first line of each file says what the code does. Where the
  code cannot tell (what a picture says, what a number stands for) the note says "a guess" or "not in the code".
  None of the names come from an older map. Functions that are the same, instruction for instruction, as one in the
  race program have its name.
- **The code nothing can reach is out:** 265 functions, 19,613 bytes, in `src/unused/menu` (tools/dead_code.py). The menu carried
  the same drawing and matrix code as the race and called little of it.

The folders: title (logos, the title), mode (the menu of six), select (course, car, race type), link, records,
options, save and bup (the save and the BIOS's backup library), screen and text (drawing on VDP2), fade; matrix, math,
camera, race and draw hold what the menu shares with the race. asm holds what has no name: unused code and data.

## Where each patch went

| Change | What it does |
|---|---|
| arcade_skill | Options > DIFFICULTY has a fourth value, ARCADE: the arcade's computer cars (docs/arcade_ai.md) |
| attract_save_slct | keeps the attract choice in the save |
| bgm_menu | the BGM list with the '95 songs |
| car_pictures | car select shows a car on DUSA's body, in the livery of the gearbox under the cursor |
| course_song | L and R pick the course's song on the course select (docs/music.md) |
| menu_title | DUSA's title on the menu's press-start page |
| original_music | '95 music by default in a new save (src/name and src/backup have it too) |
| save_ext_slct | the records file's extra bytes |
| start_latch | Start confirms one step per press |
| ultimate_settings | Options > ULTIMATE SETTINGS: attract mode, speedometer, coach (docs/ultimate_settings.md) |
| steering_menu | Options > Key config: STEERING, and EDIT for TYPE E |

`grep -rl "Ultimate: car_pictures" src/menu` lists a change's files; its notes are at the top of the first.
