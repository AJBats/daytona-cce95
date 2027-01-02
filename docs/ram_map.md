# The map of RAM

What every byte of the console's memory is for, from the first address to the last, for each program. `tools/ram_map.py`
writes this file from its table (tools/ram_map_table.py) and the built programs, and checks that no byte is left out
and that no two things share a place without saying when.

- **Only one of the six programs is loaded at a time**, at 06028000. The main program stays. So a place can hold one
  thing in the race and another in the menu.
- **Course 0 to 4** is the number in a file's name (CSn_COL.BIN) and in 002FC22F: 0 Three Seven Speedway, 1 Dinosaur Canyon,
  2 Sea-Side Street Galaxy, 3 National Park Speedway, 4 Desert City. The menu lists them in this order, so the largest,
  course 2, is the third on the select screen. (Looked at in the emulator: the third line loads course 2.)
- **The names in brackets** are in the source: src/memory.s has what every program sees, src/&lt;program&gt;/memory.s
  its own places, src/shared.s the block that all share. A program's variables are labels in it (the race's in src/race/ram.s).
- **To ask about one address:** `python3 tools/ram_map.py 002FC233`. It says which program has what there.
- **FREE** means that nothing in the source uses it. They are listed at the end.
- **It was checked against a recording** of the whole game: 2,049 stretches of play, every screen, all five courses, one
  and two players, with for each byte which instruction read, wrote or ran it. Nothing used a FREE place but what
  clears or loads whole areas, and two reads in a race that froze (below). A modem link was not played, so what is said of it
  comes from the code alone. `tools/ram_map_check.py` does the comparison.
- **The room behind the race was also tested with a pattern**, written into 060500F8 to 06051607 and 06056A58 to 060577FF
  as soon as the race was loaded and looked at again until it left: one and two players on courses 0 and 2, the attract,
  and a Link Battle on course 0 between two linked emulators. No byte changed. The room behind the main program,
  06018E52 to 0601AFFF, was tested the same way in all but the Link Battle, and in the menu, the name entry and the staff
  roll. A recording of a short race on course 2, with one and with two players, has no access to them at all. This was
  an emulator and not a Saturn, and play over the modem was not tested.

## Work RAM low, 00200000 to 002FFFFF

1 MB, slow. The main program clears only the shared block, at the start. Everything else is written over by what comes next.

| From | To | Bytes | Program | What it holds |
|---|---|---|---|---|
| 00200000 | 0020DEFF | 56 KB | all | The race as it was driven (RACE_RECORDING): the car's place and turn, tick by tick, for the replay and the ghost. The race writes it; the other programs leave it, so that the replay can run after the name entry. When the console starts the main program reads CRASH.BIN here and moves it to crash_screen. |
| 0020DF00 | 00210EFF | 12 KB | all | The disc's ghost of the course, CSn_GST.PAD (DISC_GHOST), 12288 bytes. The menu reads it when the time attack is against it. |
| 00210F00 | 0021FEFF | 60 KB | all | The five stored ghosts, 12288 bytes a course (STORED_GHOSTS). The first long of each is 0 if there is none. They are saved from here, with the 273 bytes behind them, as one file. |
| 0021FF00 | 0021FFFF | 256 | all | The tail of the ghosts' save file (GHOST_SAVE): the five ghosts' times. The file's last four bytes, its sum, lie at 0022000D to 00220010, in the place below. |
| 00220000 | 00221AE9 | 6.7 KB | the backup check | MES_BG.DAT: the messages' background (the MES_BG_ names). *With a message.* |
| 00220000 | 00233F63 | 80 KB | the menu | STARTn.BIN: the picture of the course before its race (the STARTn_ names). *As a race is about to load.* |
| 00220000 | 002488D7 | 162 KB | the menu | TITLED.BIN: the title, the six modes, the letters (the TITLED_ names), and from 00242300 src/menu_title.c. *At the title.* |
| 00220000 | 00252433 | 201 KB | the backup check | LOGO.DAT, to 00251533, or LOGO2.DAT with the modem: the logos (the LOGO_ and LOGO2_ names). *At the logos.* |
| 00220000 | 0025C33B | 241 KB | the staff roll | END_DATA.BIN on its way to video memory. *At the start.* |
| 00220000 | 0025E7FF | 250 KB | the staff roll | The staff roll's maps (ROLL_MAP), 128 cells a row: credit_pieces go into them, then two layers show them row by row. *While it rolls.* |
| 00220000 | 0027893F | 354 KB | the race | Where the race reads SCREEN.BIN, or RANK.BIN and DEMOTTL.BIN, the far background and the hoods, to hand them out to video memory (LOAD_PLACE). *Before the ground is read.* |
| 00220000 | 00278B8F | 355 KB | the name entry | NAMED.BIN: the name entry and the records after a race (the NAMED_ names). |
| 00220000 | 00278FFF | 356 KB | the two-player result | **Free:** this program has its pictures in its own file. |
| 00220000 | 002AA575 | 553 KB | the race | The ground, CSn_COL.BIN: the grid of the lower level (GROUND), of the upper one (+4000h, GROUND_UPPER) and the pieces of road (+8000h, GROUND_PIECES, 52 bytes each). Course 2 has the most, 566,646 bytes; the others end between 0023B603 and 0025F93F. *While a race runs.* |
| 00240000 | 00252C93 | 75 KB | the backup check | MESn.DAT: the message (the MESn_ names). MES13.DAT is the longest. *With a message.* |
| 002488D8 | 0024FFFF | 30 KB | the menu | **Free:** between the title and the page of a mode. |
| 00250000 | 002F408B | 656 KB | the menu | The chosen page's file (MODE_FILE): ARC.DAT to 002D972F, TA.DAT to 002DDB2F, TWO_P.DAT to 002D9AEF, OPT.DAT to 002B6133, REC.DAT to 0027EBB3, XBANDISE.DAT to 002E327F, LINK.DAT to the end. The ARC_, TA_, TWO_P_, OPT_, REC_, XBAND_ and LINK_ names go down to each picture. |
| 00252C94 | 002FBFFF | 677 KB | the backup check | **Free:** behind the files. |
| 0025E800 | 002FBFFF | 630 KB | the staff roll | **Free:** behind the file. |
| 00278B90 | 00278FFF | 1.1 KB | the name entry | **Free:** before the picture. |
| 00279000 | 00280FFF | 32 KB | the name entry | Our picture of the car, from NAME95.BIN. Our code at the end of NAMED.BIN, 00278780 on, reads it here (tools/name_pictures.py). |
| 00279000 | 00288FFF | 64 KB | the two-player result | Our two pictures of cars, from NAME95.BIN, on their way to video memory (tools/name_pictures.py). |
| 00279000 | 0029E025 | 148 KB | the race | ARC1.BIN, the same for Dinosaur Canyon. *On Dinosaur Canyon, on a disc built with the arcade ROM.* |
| 00279000 | 002A80B7 | 188 KB | the race | ARC0.BIN, the coach's lines that only the arcade has (src/race/sound/arcade_lines.c): behind Three Seven's ground and what LOAD_PLACE takes before it, and only there. *On Three Seven, on a disc built with the arcade ROM.* |
| 00281000 | 002FBFFF | 492 KB | the name entry | **Free:** what the race left there is still in it. |
| 00289000 | 002FBFFF | 460 KB | the two-player result | **Free:** behind them. |
| 002A8680 | 002DBFFF | 206 KB | the race | What our attract plays: how the cars drive and which blocks show, a piece a course from the top down (tools/build_attract.py), brought by load_attract_half. On course 2 the ground covers the first bytes, which are another course's. *In our attract.* |
| 002AA576 | 002AFFFF | 23 KB | the race | **Free:** between the largest ground and the next file. *In a race.* |
| 002B0000 | 002BAE5F | 44 KB | the race | RESULT.BIN on its way to video memory (SCREEN_FILE). *After the race, or at GAME OVER.* |
| 002B0000 | 002C0477 | 65 KB | the race | S_END.BIN, the same, for the credits over the scene after the race. *For the credits.* |
| 002BB000 | 002C0DB3 | 23 KB | the race | XBERR.BIN, the messages of a link that broke (LINK_ERROR_PICTURES). *With the modem.* |
| 002C0DB4 | 002DBFFF | 109 KB | the race | **Free:** between the last of these files and the tuning. *In a race.* |
| 002C1000 | 002D5047 | 80 KB | the race | ARC2.BIN, the same for Seaside Street Galaxy. *On Seaside, on a disc built with the arcade ROM.* |
| 002DC000 | 002E0FFF | 20 KB | the race | CMVDATA.BIN, the tuning: src/tuning. |
| 002E1000 | 002E23A7 | 4.9 KB | the race | The signs' maps from SCREEN.BIN (SIGNS and the SIGN_ names): every word, digit and box of the driving screen. RANK.BIN and S_END.BIN bring theirs to the same place. |
| 002E23A8 | 002E277F | 984 | the race | **Free:** behind the signs. |
| 002E2780 | 002E311F | 2.4 KB | the race | The second player's hood, four leans of 44 x 7 cells (SECOND_HOOD_MAP). *With two players.* |
| 002E2780 | 002E4DFF | 9.6 KB | the race | Our attract's code and its variables, src/attract.c, from DEMOTTL.BIN. *In our attract.* |
| 002E3120 | 002E3ABF | 2.4 KB | the race | **Free:** behind the second hood. *In a race.* |
| 002E3AC0 | 002F2C3B | 60 KB | the race | The pit crew's movements, from SCREEN.BIN (PIT_CREW_MOTIONS). RESULT.BIN puts the results' words over the first 3156 bytes (the RESULT_ names) once the race is over. *In a race.* |
| 002F2C3C | 002F2CBF | 132 | the race | **Free:** between the movements and the hood. The routine that copies a movement reads one long past the last, 002F2C3C, and drops it. |
| 002F2CC0 | 002F3FFF | 4.8 KB | the race | The hood, four leans of 44 x 14 cells; with two players the first one's, to 002F365F (HOOD_MAP). |
| 002F4000 | 002F8347 | 17 KB | the race | The computer's cars' paths, OTLINEn.BIN (AI_PATHS). Course 2 has the most. |
| 002F408C | 002FBFFF | 32 KB | the menu | **Free:** behind the longest page. What the race left there is still in it. |
| 002F8348 | 002FA387 | 8.1 KB | the race | The first points of the paths once more: ai_cars_setup copies them behind the end, so that a car near the finish line can look ahead without going back to the start. On course 2 it ends here, on the others before. |
| 002FA388 | 002FBFFF | 7.1 KB | the race | **Free:** behind that. |
| 002FC000 | 002FD731 | 5.8 KB | all | The settings, results and records that the programs hand to each other: src/shared.s has each by name. Nothing uses 002FC08B, 002FC209 to 002FC20B, 002FC222 to 002FC22E and 002FC239 to 002FC23B, 20 bytes between them. |
| 002FD732 | 002FD73F | 14 | all | **Free:** in the middle of the shared block. The main program clears it at the start, so it stays 0. |
| 002FD740 | 002FD77F | 64 | all | The save's extra part, 64 bytes that go with the records file: the steering models and the EDIT layouts (SHARED_STEERING, SHARED_EDIT_LAYOUTS), to 002FD75F, and Options > ULTIMATE SETTINGS' coach, speed unit, random attract and drones (SHARED_COACH, SHARED_SPEED_UNIT, SHARED_ATTRACT_RANDOM, SHARED_DRONES), to 002FD764. The other 27 are saved too and have no use yet. |
| 002FD780 | 002FFFFF | 10 KB | all | The disc's directory for the file library, 432 entries of 24 bytes (DISC_DIRECTORY). |

## Work RAM high, 06000000 to 060FFFFF

1 MB, fast: all code runs here.

| From | To | Bytes | Program | What it holds |
|---|---|---|---|---|
| 06000000 | 06000FFF | 4.0 KB | all | The BIOS's: the CPUs' tables of interrupts, its routines' addresses (the SYS_ names) and its variables. The slave CPU's stack goes down from its end; the recording saw it reach 06000E88. |
| 06001000 | 06001FFF | 4.0 KB | all | The master CPU's stack, down from 06002000 (MASTER_STACK). The recording saw it reach 06001D90. |
| 06002000 | 06002EFF | 3.8 KB | all | The disc's first sectors, which the BIOS reads: Sega's start code. |
| 06002F00 | 06003EFF | 4.0 KB | all | The modem library, GAMEINFO/XBLIBNET.BIN, with its table of routines at 06002F9C (the XBAND_ names). It is here on every start, modem or not: the disc's first file (0 in the root) writes it behind the start code, DAYT_IP.BIN. |
| 06003F00 | 06003F0B | 12 | all | What the slave CPU did: how far its command list goes (SLAVE_LIST_END), and two words for unused code. |
| 06003F0C | 060050FF | 4.5 KB | all | The rest of the modem library, to 060050C5. Nothing else in our source uses it. |
| 06005100 | 06005117 | 24 | all | What the slave CPU is to do: the routine (SLAVE_ROUTINE), and what the race hands to it. |
| 06005118 | 060051FF | 232 | all | **Free:** before the main program. |
| 06005200 | 0601A445 | 85 KB | all | The main program, src/main, with its variables. It stays while the others come and go. In it lie our blocks: vdp1x_block, race_block, crash_screen. |
| 0601A446 | 0601AFFF | 2.9 KB | all | **Free:** the room the main program can grow in. |
| 0601B000 | 0601BCFF | 3.2 KB | all | The VDP1's command list: its first commands (COMMANDS), the screen's clipping and the player's signs. |
| 0601BD00 | 0601BEFF | 512 | all | Its two views, with two players (COMMANDS_VIEW_1, COMMANDS_VIEW_2). |
| 0601BF00 | 0601BFFF | 256 | all | The grey gouraud tables (GREY_SHADES). |
| 0601C000 | 06020FFF | 20 KB | all | The master CPU's commands, up to 06020EFF (COMMANDS_MASTER). |
| 06021000 | 06025FFF | 20 KB | all | The slave CPU's, up to 06025EFF (COMMANDS_SLAVE). |
| 06026000 | 06026FFF | 4.0 KB | all | The master's gouraud tables, 8 bytes each (SHADES_MASTER). No model asked for one in the recording. |
| 06027000 | 06027FFF | 4.0 KB | all | The slave's (SHADES_SLAVE). The same. |
| 06028000 | 0602FE5B | 32 KB | the staff roll | The program that is loaded, with its variables (OVERLAY). |
| 06028000 | 06035F53 | 56 KB | the backup check | The program that is loaded, with its variables (OVERLAY). |
| 06028000 | 0603D64B | 86 KB | the name entry | The program that is loaded, with its variables (OVERLAY). |
| 06028000 | 0605352F | 173 KB | the menu | The program that is loaded, with its variables (OVERLAY). |
| 06028000 | 06057023 | 188 KB | the race | The program that is loaded, with its variables (OVERLAY). |
| 06028000 | 060920AF | 424 KB | the two-player result | The program that is loaded, with its variables (OVERLAY). |
| 0602FE5C | 060FFBFF | 831 KB | the staff roll | **Free:** behind the program. |
| 06035F54 | 0609FFFF | 424 KB | the backup check | **Free:** the room it can grow in. |
| 0603D64C | 060577FF | 104 KB | the name entry | **Free:** the room it can grow in. |
| 06053530 | 0609FFFF | 307 KB | the menu | **Free:** the room the menu can grow in. |
| 06057024 | 060577FF | 2.0 KB | the race | **Free:** the room the race can grow in, code and variables together. |
| 06057800 | 060578BF | 192 | the race | What the drawing needs, the master CPU's: the lens, the light, the clipping, where the next commands go (RENDER_MASTER). |
| 06057800 | 06057CBF | 1.2 KB | the name entry | What the drawing needs, as in the race: this program draws its letters in 3D (RENDER_MASTER, RENDER_SLAVE, the cut corners between). |
| 060578C0 | 060578FF | 64 | the race | **Free:** behind it. |
| 06057900 | 06057A2F | 304 | the race | The corners of a polygon that the screen's edge cuts, while cut_left_right and cut_top_bottom cut it. |
| 06057A30 | 06057BFF | 464 | the race | **Free:** behind them. |
| 06057C00 | 06057CBF | 192 | the race | The same for the slave CPU (RENDER_SLAVE). |
| 06057CC0 | 06057CFF | 64 | the race | **Free:** behind it. |
| 06057CC0 | 06057CFF | 64 | the name entry | **Free:** behind it. |
| 06057D00 | 06057E2F | 304 | the race | The slave CPU's cut corners. |
| 06057D00 | 06057E2F | 304 | the name entry | The slave CPU's cut corners. This program draws with the master alone. |
| 06057E30 | 06057FFF | 464 | the race | **Free:** behind them. |
| 06057E30 | 06057FFF | 464 | the name entry | **Free:** behind them. |
| 06058000 | 0605BFFF | 16 KB | the race | A model's points as the camera sees them, the master CPU's (POINTS_MASTER). |
| 06058000 | 0605FFFF | 32 KB | the name entry | A model's points (POINTS_MASTER, POINTS_SLAVE). The recording saw it use them up to 06058477. |
| 0605C000 | 0605FFFF | 16 KB | the race | The slave CPU's (POINTS_SLAVE). |
| 06060000 | 06064FFF | 20 KB | the race | The drawing order: 2560 depths of 8 bytes, the first command of the master's list and of the slave's (BUCKETS). The second view's from 06062800. |
| 06060000 | 06064FFF | 20 KB | the name entry | The drawing order (BUCKETS). |
| 06065000 | 0606500B | 12 | the race | **Free:** between the drawing order and its notes. |
| 06065000 | 06068FFF | 16 KB | the name entry | Whether a depth has anything (BUCKET_FLAGS). Not seen used here. |
| 0606500C | 0606500F | 4 | the race | Never 0: it stops the search for noted depths (src/race/draw/bucket_scan.s). |
| 06065010 | 06065A0F | 2.5 KB | the race | A note for each of the 2560 depths, 1 if it has a command, from either CPU (BUCKET_NOTES). |
| 06065A10 | 06065FFF | 1.5 KB | the race | **Free:** some of what CCE kept for flags of the depths (BUCKET_FLAGS). |
| 06066000 | 06068D17 | 11 KB | the race | Variables of the race that stand apart from its others (`.far` of src/race/race.ld): what a car can knock over, Seaside Galaxy's animals, the pit crew, the start lights, the computer's cars' windows (AI_GLASS_PICTURE), the arcade AI's and, from race_model_ram, the places of the course's models. |
| 06068D18 | 06068FFF | 744 | the race | **Free:** behind them. |
| 06069000 | 0609FFFF | 220 KB | the name entry | **Free:** behind it. |
| 06069000 | 060EA8B7 | 518 KB | the race | The models (MODELS), file after file: the course's, its objects', the men of the pit crew, each player's car, the computer's cars. They come to 060EA8B7 on course 2 with DUSA's computer's cars (tools/drone_paint.py), 060E8EE7 with CCE's; the other courses end far before. |
| 060920B0 | 0609AFFF | 36 KB | the two-player result | **Free:** the room it can grow in. The file fills it with zeros. |
| 0609B000 | 0609B30F | 784 | the two-player result | Our code and tables for the pictures of the cars (OUR_PICTURES_CODE), at the end of the file. From 0609B300 the name of the picture file. |
| 0609B310 | 060FFBFF | 402 KB | the two-player result | **Free:** behind the program. |
| 060A0000 | 060A3FFF | 16 KB | the menu, the name entry, the backup check | The BIOS's backup library, unpacked (BACKUP_LIBRARY). The 16 KB are from Sega's manual. |
| 060A4000 | 060AFFFF | 48 KB | the menu | **Free:** between the library and the pictures. |
| 060A4000 | 060FFBFF | 367 KB | the name entry, the backup check | **Free:** behind the library. |
| 060B0000 | 060E13D7 | 197 KB | the menu | PICS95.BIN (PICS95): the pictures of the cars on DAYTONA USA's bodies, and of src/menu_title.c, then the songs' names for the course select. |
| 060E13D8 | 060FFBFF | 122 KB | the menu | **Free:** behind them. |
| 060EA8B8 | 060ED0FF | 10 KB | the race | **Free:** behind the models of the largest course. On the others there is far more. |
| 060ED100 | 060FD273 | 64 KB | the race | Which parts of the course are seen from where, CSn_BLK.BIN (SECTOR_MAP_FILE). Course 2 has the most; the others end before 060F7BB3. *Up to the end of the course at hand.* |
| 060FC000 | 060FD3FF | 5.0 KB | the race | The practice cars of our driving bot, 512 bytes each (src/bot). *In test builds only, on the short maps.* |
| 060FD274 | 060FD3FF | 396 | the race | **Free:** behind the largest map. *On course 2.* |
| 060FD400 | 060FF9FF | 9.5 KB | the race | The computer's cars, 256 bytes each (AI_CARS): the first 38. |
| 060FFA00 | 060FFAFF | 256 | the race | The 39th, or player 2's car while it drives itself (AUTOPILOT_2). |
| 060FFB00 | 060FFBFF | 256 | the race | Player 1's car while it drives itself (AUTOPILOT_1). |
| 060FFC00 | 060FFC0F | 16 | all | The main program's list of tasks: the first, the last, how many records and blocks are free (TASK_LIST). |
| 060FFC10 | 060FFFFF | 1008 | all | **Free:** behind it, to the end of work RAM. |

## The sound CPU's memory, 25A00000 to 25A7FFFF

512 KB. Its places are named at the top of src/sound/sound.s, at their address in the sound CPU, which is without the 25A.

| From | To | Bytes | Program | What it holds |
|---|---|---|---|---|
| 25A00000 | 25A003FF | 1.0 KB | all | The sound CPU's table of interrupts. |
| 25A00400 | 25A00FFF | 3.0 KB | all | What the main CPU and the driver share: errors (0410, 0416), switches (0480, 0483 mono), the map of the sounds in use (0500, 32 of 8 bytes), eight places for commands (0700, 16 bytes each), what each sequence does (0780), the output's level (0790), the last commands (0800). |
| 25A01000 | 25A06EFF | 24 KB | all | The driver, SDDRVS.TSK, src/sound. It ends at 25A05F6F; behind that is room to grow. |
| 25A06F00 | 25A06FFF | 256 | all | The engines (SOUND_ENGINE): what the race writes for each player, and what was used last. |
| 25A07000 | 25A07FFF | 4.0 KB | all | The driver's sequences: 8 of 16 channels of 32 bytes. |
| 25A08000 | 25A09FFF | 8.0 KB | all | The 32 slots of the chip (8000), the queue of MIDI messages (8A00), what goes out (9000), the sequences (9800) and the notes due to end (9C00). The sound CPU's stack goes down from A000, seen as far as 9F00. |
| 25A0A000 | 25A0AFFF | 4.0 KB | all | The area map of the sound file, which load_sounds writes (SOUND_MAPS), 66 bytes at most. Nothing else is seen to use the rest. |
| 25A0B000 | 25A7FE93 | 468 KB | all | The sound file (SOUND_FILE): DAYTONA.SND and the others for the race, SELECT.SND in the menu, G01.SND to G40.SND, the words for a place. 478,868 bytes each at most. |
| 25A7FE94 | 25A7FFFF | 364 | all | **Free:** behind the largest sound file. |

## The VDP1's memory, 25C00000 to 25C7FFFF

512 KB: the chip that draws the 3D.

| From | To | Bytes | Program | What it holds |
|---|---|---|---|---|
| 25C00000 | 25C0CFFF | 52 KB | all | The command list, as it was made at 0601B000: the master CPU's part, the slave's from 25C06000, and the gouraud tables. |
| 25C0D000 | 25C0D0FF | 256 | all | **Free:** behind the list. |
| 25C0D100 | 25C0E63F | 5.3 KB | the race | The needles of the rev counter, from SCREEN.BIN; the letters of GAME OVER once RESULT.BIN brings them, to 25C0DCFF (GAME_OVER_PICTURES). |
| 25C0D100 | 25C7FFFF | 460 KB | all but the race | **Free:** these programs draw with the VDP2 alone, but for the name entry's letters, which have no textures. What the race left there is still in it. |
| 25C0E640 | 25C100FF | 6.7 KB | the race | **Free:** before the textures. |
| 25C10100 | 25C7E3BB | 441 KB | the race | The textures (TEXTURES), file after file as the models are. Course 4 in a linked race with the computer's cars, in DUSA's paint, has the most. |
| 25C7E3BC | 25C7E7FF | 1.1 KB | the race | **Free:** behind the most textures. |
| 25C7E800 | 25C7F29F | 2.7 KB | the race | The cars on the map of the course, and pictures of the pit stop, from SCREEN.BIN. |
| 25C7F2A0 | 25C7FFFF | 3.3 KB | the race | **Free:** behind them. |

## The VDP1's picture, 25C80000 to 25CBFFFF

| From | To | Bytes | Program | What it holds |
|---|---|---|---|---|
| 25C80000 | 25CBFFFF | 256 KB | all | The picture that is being drawn, 256 KB; the other one is on the screen, and the chip swaps the two. The CPUs don't write here. |

## The VDP2's memory, 25E00000 to 25E7FFFF

512 KB: the chip that shows flat layers, NBG0 to NBG3. A layer has a map of cells, and the cells are numbers of 8 x 8 characters.

| From | To | Bytes | Program | What it holds |
|---|---|---|---|---|
| 25E00000 | 25E01FFF | 8.0 KB | the menu, the name entry, the backup check | The letters and words of the screen at hand (CHARS_TEXT). |
| 25E00000 | 25E1FFFF | 128 KB | the race | The far background's characters, CSn.BG, from 25E00040: to 25E1FD3F for the largest. In the attract the title's 256 colours of characters. |
| 25E00000 | 25E1FFFF | 128 KB | the staff roll | **Free:** before them. |
| 25E00000 | 25E1FFFF | 128 KB | the two-player result | The characters of the result: letters, digits, WINNER and LOSER. The one at 25E01DE0 stays empty (BLANK_CELL). |
| 25E02000 | 25E08FFF | 28 KB | the menu, the name entry, the backup check | More of them; from 25E02000 the seconds while two consoles look for each other (CHARS_LINK_DIGITS). |
| 25E09000 | 25E09FFF | 4.0 KB | the menu, the name entry, the backup check | The select screens' digits (CHARS_DIGITS). |
| 25E0A000 | 25E0BFFF | 8.0 KB | the menu, the name entry, the backup check | The options' rows (CHARS_OPTIONS). |
| 25E0C000 | 25E0FFFF | 16 KB | the menu, the name entry, the backup check | What only linked play shows (CHARS_OTHER_CONSOLE). |
| 25E10000 | 25E17FFF | 32 KB | the menu, the name entry, the backup check | Player 1's car (CHARS_CAR_1). Its first character stays empty: a layer is cleared with it. |
| 25E18000 | 25E1FFFF | 32 KB | the menu, the name entry, the backup check | Player 2's car (CHARS_CAR_2). |
| 25E20000 | 25E23FFF | 16 KB | the two-player result | NBG1's map (PAGES_NBG1). |
| 25E20000 | 25E2C23F | 49 KB | the race | The signs' characters (SIGN_CHARS), from SCREEN.BIN; RANK.BIN's or RESULT.BIN's in their time. *When no credits run.* |
| 25E20000 | 25E2FFFF | 64 KB | the menu, the name entry, the backup check | The background's characters (CHARS_BACK). |
| 25E20000 | 25E3E77F | 122 KB | the staff roll | The staff roll's characters, from END_DATA.BIN. |
| 25E24000 | 25E27FFF | 16 KB | the two-player result | NBG2's (PAGES_NBG2). |
| 25E28000 | 25E3FFFF | 96 KB | the two-player result | **Free:** behind it. |
| 25E29460 | 25E3EFFF | 87 KB | the race | The letters of the credits, from S_END.BIN, to 25E384BF, and behind them the picture that wipe_in_picture and wipe_in_task build up as it wipes in. *For the credits.* |
| 25E2C240 | 25E3EFFF | 75 KB | the race | **Free:** behind the signs' characters. *When neither credits nor title show.* |
| 25E30000 | 25E30F23 | 3.8 KB | the race | The letters of the title, from DEMOTTL.BIN. *In the attract.* |
| 25E30000 | 25E3FFFF | 64 KB | the menu, the name entry, the backup check | The backup messages' own background (CHARS_MESSAGE), or the end of a large background. |
| 25E3E780 | 25E3FFFF | 6.1 KB | the staff roll | **Free:** behind them. |
| 25E3F000 | 25E3F7FF | 2.0 KB | the race | The far background's scroll, line by line (FAR_BACKGROUND_LINES), with two players. |
| 25E3F800 | 25E3FFFF | 2.0 KB | the race | The hood's (HOOD_LINES), a long a line. |
| 25E40000 | 25E413FF | 5.0 KB | the race | The characters of the starter's board, from SCREEN.BIN. *In a race.* |
| 25E40000 | 25E43FFF | 16 KB | the two-player result | NBG3's, the cars (PAGES_NBG3). |
| 25E40000 | 25E5DBBF | 119 KB | the staff roll | Its picture's characters, from END_DATA.BIN. |
| 25E40000 | 25E5FFFF | 128 KB | the race | The title's characters, from DEMOTTL.BIN, and what else our title needs (TITLE_CHARS_2). *In the attract.* |
| 25E40000 | 25E5FFFF | 128 KB | the menu, the name entry, the backup check | The second picture's characters, 256 colours: the title, a logo, the course, the car, the controllers (CHARS_PICTURE). |
| 25E41400 | 25E5A9FF | 102 KB | the race | The hood's characters, 256 colours (HOOD_CHARS). The second player's F600h on, from 25E50A00, to 25E5FFFF. *In a race.* |
| 25E44000 | 25E47FFF | 16 KB | the two-player result | NBG0's (PAGES_NBG0). |
| 25E48000 | 25E5FFFF | 96 KB | the two-player result | **Free:** behind the maps. |
| 25E5AA00 | 25E5FFFF | 22 KB | the race | The second player's hood, its rest. With one player it is free. *In a race.* |
| 25E5DBC0 | 25E5FFFF | 9.1 KB | the staff roll | **Free:** behind them. |
| 25E60000 | 25E63FFF | 16 KB | the menu, the name entry, the backup check, the staff roll | NBG2: the map (MAP_NBG2), and its right half. |
| 25E60000 | 25E67FFF | 32 KB | the race | NBG0: the far background's map (FAR_BACKGROUND_MAP), four pages of 64 x 64 cells. The files fill them to 25E638FF. |
| 25E60000 | 25E6B07F | 44 KB | the two-player result | The characters of the cars' pictures and of the large words, 256 colours. |
| 25E64000 | 25E67FFF | 16 KB | the menu, the name entry, the backup check, the staff roll | NBG0: the background's map (MAP_NBG0). |
| 25E68000 | 25E69FFF | 8.0 KB | the race | NBG1: the hood (HOOD_SCREEN). |
| 25E68000 | 25E6BFFF | 16 KB | the menu, the name entry, the backup check, the staff roll | NBG3's map (MAP_NBG3). |
| 25E6A000 | 25E6BFFF | 8.0 KB | the race | NBG2: the signs (HUD_SCREEN). |
| 25E6B080 | 25E7FFFD | 84 KB | the two-player result | **Free:** behind them. |
| 25E6C000 | 25E6DFFF | 8.0 KB | the race | NBG3: the starter's board, and the fuel sign with two players (BOARD_SCREEN). |
| 25E6C000 | 25E6FFFF | 16 KB | the menu, the name entry, the backup check, the staff roll | NBG1: the second picture's map (MAP_NBG1). |
| 25E6E000 | 25E7BFFF | 56 KB | the race | **Free:** behind the maps. The main program clears it once. |
| 25E70000 | 25E77FFF | 32 KB | the menu | The layer of the title's subtitle, src/menu_title.c. |
| 25E70000 | 25E7FFFD | 64 KB | the name entry, the backup check, the staff roll | **Free:** behind the maps. |
| 25E78000 | 25E7FFFD | 32 KB | the menu | **Free:** behind it. |
| 25E7C000 | 25E7FFFD | 16 KB | the race | Our title's two screens (TITLE_SCREEN_1, TITLE_SCREEN_2) in the attract, else free. |
| 25E7FFFE | 25E7FFFF | 2 | all | The colour behind everything (BACK_COLOUR). |

## The VDP2's colours, 25F00000 to 25F00FFF

2048 colours, a word each.

| From | To | Bytes | Program | What it holds |
|---|---|---|---|---|
| 25F00000 | 25F0003F | 64 | the race | The boot's and the crash screen's text (first 16), the starter's board (0020). |
| 25F00000 | 25F007FF | 2.0 KB | all but the race | The colours of the screen at hand: banks of 16, or 256 for a large picture. Each file brings its own. |
| 25F00040 | 25F001DF | 416 | the race | **Free:** between them. |
| 25F001E0 | 25F001FF | 32 | the race | The title's letters, in the attract. |
| 25F00200 | 25F003FF | 512 | the race | The far background's 256. |
| 25F00400 | 25F005FF | 512 | the race | The signs' 16 banks of 16. |
| 25F00600 | 25F007FF | 512 | the race | The hoods', 128 a player (HOOD_COLOURS); in the attract the title's 256. |
| 25F00800 | 25F009FF | 512 | the race | The same at half their brightness (HOOD_COLOURS_DARK). |
| 25F00800 | 25F00FFF | 2.0 KB | all but the race | **Free:** no file and no code of these programs writes here. |
| 25F00A00 | 25F00DFF | 1.0 KB | the race | **Free:** no file and no code of the race writes here. |
| 25F00E00 | 25F00EBF | 192 | the race | Of the VDP1's pictures that have a palette: the pit stop's and the map's (0E00), the needles' and GAME OVER's (0E80). |
| 25F00EC0 | 25F00FFF | 320 | the race | **Free:** behind them. The textures carry their own colours. |

## What is not settled

- **The modem library**, 06002F9C on: its 23 routines are called by address, and
  what 06002FF4 does is not known (XBAND_2FF4).
- **The gouraud tables of both CPUs**, 06026000 to 06027FFF: the code makes room for them, and no model of the recording used one.
- **Pictures nothing shows**, in files that are loaded anyway: in SCREEN.BIN the mph sign, the words TOTALTIME and TRAFFIC, and
  two unnamed groups at SIGNS + 722h and + 966h; in RESULT.BIN the course names, the place words, COURSE RECORD, FASTEST LAP, LAP TIME and REPLAY YES NO.
- **Two reads of a FREE byte**, 060051AB and 06057F6C, both by the second CPU in a two-player race where a camera had left the
  course's map. Its drawing code then follows an address that is none (camera_block finds no sector).

## What is free

Nothing in the source uses these, and the recording saw nothing use them. A place that is free in one program can be in use in another. What only stays in place, such as the race's recording while the name entry runs, is not listed here.

| From | To | Bytes | Program | |
|---|---|---|---|---|
| 00220000 | 00278FFF | 356 KB | the two-player result | this program has its pictures in its own file. |
| 002488D8 | 0024FFFF | 30 KB | the menu | between the title and the page of a mode. |
| 00252C94 | 002FBFFF | 677 KB | the backup check | behind the files. |
| 0025E800 | 002FBFFF | 630 KB | the staff roll | behind the file. |
| 00278B90 | 00278FFF | 1.1 KB | the name entry | before the picture. |
| 00281000 | 002FBFFF | 492 KB | the name entry | what the race left there is still in it. |
| 00289000 | 002FBFFF | 460 KB | the two-player result | behind them. |
| 002AA576 | 002AFFFF | 23 KB | the race | between the largest ground and the next file. *In a race.* |
| 002C0DB4 | 002DBFFF | 109 KB | the race | between the last of these files and the tuning. *In a race.* |
| 002E23A8 | 002E277F | 984 | the race | behind the signs. |
| 002E3120 | 002E3ABF | 2.4 KB | the race | behind the second hood. *In a race.* |
| 002F2C3C | 002F2CBF | 132 | the race | between the movements and the hood. The routine that copies a movement reads one long past the last, 002F2C3C, and drops it. |
| 002F408C | 002FBFFF | 32 KB | the menu | behind the longest page. What the race left there is still in it. |
| 002FA388 | 002FBFFF | 7.1 KB | the race | behind that. |
| 002FD732 | 002FD73F | 14 | all | in the middle of the shared block. The main program clears it at the start, so it stays 0. |
| 06005118 | 060051FF | 232 | all | before the main program. |
| 0601A446 | 0601AFFF | 2.9 KB | all | the room the main program can grow in. |
| 0602FE5C | 060FFBFF | 831 KB | the staff roll | behind the program. |
| 06035F54 | 0609FFFF | 424 KB | the backup check | the room it can grow in. |
| 0603D64C | 060577FF | 104 KB | the name entry | the room it can grow in. |
| 06053530 | 0609FFFF | 307 KB | the menu | the room the menu can grow in. |
| 06057024 | 060577FF | 2.0 KB | the race | the room the race can grow in, code and variables together. |
| 060578C0 | 060578FF | 64 | the race | behind it. |
| 06057A30 | 06057BFF | 464 | the race | behind them. |
| 06057CC0 | 06057CFF | 64 | the race | behind it. |
| 06057CC0 | 06057CFF | 64 | the name entry | behind it. |
| 06057E30 | 06057FFF | 464 | the race | behind them. |
| 06057E30 | 06057FFF | 464 | the name entry | behind them. |
| 06065000 | 0606500B | 12 | the race | between the drawing order and its notes. |
| 06065A10 | 06065FFF | 1.5 KB | the race | some of what CCE kept for flags of the depths (BUCKET_FLAGS). |
| 06068D18 | 06068FFF | 744 | the race | behind them. |
| 06069000 | 0609FFFF | 220 KB | the name entry | behind it. |
| 060920B0 | 0609AFFF | 36 KB | the two-player result | the room it can grow in. The file fills it with zeros. |
| 0609B310 | 060FFBFF | 402 KB | the two-player result | behind the program. |
| 060A4000 | 060AFFFF | 48 KB | the menu | between the library and the pictures. |
| 060A4000 | 060FFBFF | 367 KB | the name entry, the backup check | behind the library. |
| 060E13D8 | 060FFBFF | 122 KB | the menu | behind them. |
| 060EA8B8 | 060ED0FF | 10 KB | the race | behind the models of the largest course. On the others there is far more. |
| 060FD274 | 060FD3FF | 396 | the race | behind the largest map. *On course 2.* |
| 060FFC10 | 060FFFFF | 1008 | all | behind it, to the end of work RAM. |
| 25A7FE94 | 25A7FFFF | 364 | all | behind the largest sound file. |
| 25C0D000 | 25C0D0FF | 256 | all | behind the list. |
| 25C0D100 | 25C7FFFF | 460 KB | all but the race | these programs draw with the VDP2 alone, but for the name entry's letters, which have no textures. What the race left there is still in it. |
| 25C0E640 | 25C100FF | 6.7 KB | the race | before the textures. |
| 25C7E3BC | 25C7E7FF | 1.1 KB | the race | behind the most textures. |
| 25C7F2A0 | 25C7FFFF | 3.3 KB | the race | behind them. |
| 25E00000 | 25E1FFFF | 128 KB | the staff roll | before them. |
| 25E28000 | 25E3FFFF | 96 KB | the two-player result | behind it. |
| 25E2C240 | 25E3EFFF | 75 KB | the race | behind the signs' characters. *When neither credits nor title show.* |
| 25E3E780 | 25E3FFFF | 6.1 KB | the staff roll | behind them. |
| 25E48000 | 25E5FFFF | 96 KB | the two-player result | behind the maps. |
| 25E5DBC0 | 25E5FFFF | 9.1 KB | the staff roll | behind them. |
| 25E6B080 | 25E7FFFD | 84 KB | the two-player result | behind them. |
| 25E6E000 | 25E7BFFF | 56 KB | the race | behind the maps. The main program clears it once. |
| 25E70000 | 25E7FFFD | 64 KB | the name entry, the backup check, the staff roll | behind the maps. |
| 25E78000 | 25E7FFFD | 32 KB | the menu | behind it. |
| 25F00040 | 25F001DF | 416 | the race | between them. |
| 25F00800 | 25F00FFF | 2.0 KB | all but the race | no file and no code of these programs writes here. |
| 25F00A00 | 25F00DFF | 1.0 KB | the race | no file and no code of the race writes here. |
| 25F00EC0 | 25F00FFF | 320 | the race | behind them. The textures carry their own colours. |

## Room inside the programs

Empty stretches in a program's own file. The code behind them can move up if they go.

| From | To | Bytes | Program | Behind | |
|---|---|---|---|---|---|
| 060545C8 | 060545C7 | 0 | the race | program_end | Free: room for code. The variables behind it stay where they are until it is full (src/race/race.ld). |
| 0603E100 | 0604E257 | 64 KB | the menu | records_window_bottom | Nothing leads here. The recording saw it cleared when the menu starts and never read. |
| 0603D498 | 0603DC74 | 2.0 KB | the menu | course_ticks_unused | The same. |
| 060317E8 | 060353AB | 15 KB | the backup check | colour_cycles_1 | Colour cycles that only unused functions fill. |
| 0601331C | 0601371B | 1.0 KB | the main program | free_blocks | The list of free blocks. tasks_init fills it, and nothing takes a block. |
