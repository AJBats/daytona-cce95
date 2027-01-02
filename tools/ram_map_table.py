"""The table of tools/ram_map.py: the map of all RAM. A row: first address, last address, programs, what it holds, and
when, if the place holds more than one thing in turn."""
ALL = ('race', 'menu', 'name', 'backup', 'result2p', 'ending')
MENUS = ('menu', 'name', 'backup')
NOT_RACE = ALL[1:]
RACE, MENU, NAME, BACKUP, RESULT, ENDING = ((p,) for p in ALL)
MAIN_END, PROGRAM_END = 'end of main', 'end of the program'

# Variables that stand behind what the built program says is its end.
BEHIND = {'backup': 12, 'ending': 14, 'result2p': 0x9C}

LOW = [
    (0x00200000, 0x0020DEFF, ALL, "The race as it was driven (RACE_RECORDING): the car's place and turn, tick by tick, for the replay and the ghost. The race writes it; the other programs leave it, so that the replay can run after the name entry. When the console starts the main program reads CRASH.BIN here and moves it to crash_screen."),
    (0x0020DF00, 0x00210EFF, ALL, "The disc's ghost of the course, CSn_GST.PAD (DISC_GHOST), 12288 bytes. The menu reads it when the time attack is against it."),
    (0x00210F00, 0x0021FEFF, ALL, 'The five stored ghosts, 12288 bytes a course (STORED_GHOSTS). The first long of each is 0 if there is none. They are saved from here, with the 273 bytes behind them, as one file.'),
    (0x0021FF00, 0x0021FFFF, ALL, "The tail of the ghosts' save file (GHOST_SAVE): the five ghosts' times. The file's last four bytes, its sum, lie at 0022000D to 00220010, in the place below."),
    # race
    (0x00220000, 0x002AA575, RACE, "The ground, CSn_COL.BIN: the grid of the lower level (GROUND), of the upper one (+4000h, GROUND_UPPER) and the pieces of road (+8000h, GROUND_PIECES, 52 bytes each). Course 2 has the most, 566,646 bytes; the others end between 0023B603 and 0025F93F.", 'while a race runs'),
    (0x00220000, 0x0027893F, RACE, 'Where the race reads SCREEN.BIN, or RANK.BIN and DEMOTTL.BIN, the far background and the hoods, to hand them out to video memory (LOAD_PLACE).', 'before the ground is read'),
    (0x00279000, 0x002A80B7, RACE, "ARC0.BIN, the coach's lines that only the arcade has (src/race/sound/arcade_lines.c): behind Three Seven's ground and what LOAD_PLACE takes before it, and only there.", 'on Three Seven, on a disc built with the arcade ROM'),
    (0x00279000, 0x0029E025, RACE, "ARC1.BIN, the same for Dinosaur Canyon.", 'on Dinosaur Canyon, on a disc built with the arcade ROM'),
    (0x002AA576, 0x002AFFFF, RACE, 'FREE: between the largest ground and the next file.', 'in a race'),
    (0x002A8680, 0x002DBFFF, RACE, "What our attract plays: how the cars drive and which blocks show, a piece a course from the top down (tools/build_attract.py), brought by load_attract_half. On course 2 the ground covers the first bytes, which are another course's.", 'in our attract'),
    (0x002B0000, 0x002BAE5F, RACE, 'RESULT.BIN on its way to video memory (SCREEN_FILE).', 'after the race, or at GAME OVER'),
    (0x002B0000, 0x002C0477, RACE, 'S_END.BIN, the same, for the credits over the scene after the race.', 'for the credits'),
    (0x002BB000, 0x002C0DB3, RACE, "XBERR.BIN, the messages of a link that broke (LINK_ERROR_PICTURES).", 'with the modem'),
    (0x002C0DB4, 0x002DBFFF, RACE, 'FREE: between the last of these files and the tuning.', 'in a race'),
    (0x002C1000, 0x002D5047, RACE, "ARC2.BIN, the same for Seaside Street Galaxy.", 'on Seaside, on a disc built with the arcade ROM'),
    (0x002DC000, 0x002E0FFF, RACE, 'CMVDATA.BIN, the tuning: src/tuning.'),
    (0x002E1000, 0x002E23A7, RACE, "The signs' maps from SCREEN.BIN (SIGNS and the SIGN_ names): every word, digit and box of the driving screen. RANK.BIN and S_END.BIN bring theirs to the same place."),
    (0x002E23A8, 0x002E277F, RACE, 'FREE: behind the signs.'),
    (0x002E2780, 0x002E311F, RACE, "The second player's hood, four leans of 44 x 7 cells (SECOND_HOOD_MAP).", 'with two players'),
    (0x002E2780, 0x002E4DFF, RACE, "Our attract's code and its variables, src/attract.c, from DEMOTTL.BIN.", 'in our attract'),
    (0x002E3120, 0x002E3ABF, RACE, "FREE: behind the second hood.", 'in a race'),
    (0x002E3AC0, 0x002F2C3B, RACE, "The pit crew's movements, from SCREEN.BIN (PIT_CREW_MOTIONS). RESULT.BIN puts the results' words over the first 3156 bytes (the RESULT_ names) once the race is over.", 'in a race'),
    (0x002F2C3C, 0x002F2CBF, RACE, 'FREE: between the movements and the hood. The routine that copies a movement reads one long past the last, 002F2C3C, and drops it.'),
    (0x002F2CC0, 0x002F3FFF, RACE, "The hood, four leans of 44 x 14 cells; with two players the first one's, to 002F365F (HOOD_MAP)."),
    (0x002F4000, 0x002F8347, RACE, "The computer's cars' paths, OTLINEn.BIN (AI_PATHS). Course 2 has the most."),
    (0x002F8348, 0x002FA387, RACE, "The first points of the paths once more: ai_cars_setup copies them behind the end, so that a car near the finish line can look ahead without going back to the start. On course 2 it ends here, on the others before."),
    (0x002FA388, 0x002FBFFF, RACE, 'FREE: behind that.'),
    # menu
    (0x00220000, 0x002488D7, MENU, 'TITLED.BIN: the title, the six modes, the letters (the TITLED_ names), and from 00242300 src/menu_title.c.', 'at the title'),
    (0x00220000, 0x00233F63, MENU, 'STARTn.BIN: the picture of the course before its race (the STARTn_ names).', 'as a race is about to load'),
    (0x002488D8, 0x0024FFFF, MENU, 'FREE: between the title and the page of a mode.'),
    (0x00250000, 0x002F408B, MENU, "The chosen page's file (MODE_FILE): ARC.DAT to 002D972F, TA.DAT to 002DDB2F, TWO_P.DAT to 002D9AEF, OPT.DAT to 002B6133, REC.DAT to 0027EBB3, XBANDISE.DAT to 002E327F, LINK.DAT to the end. The ARC_, TA_, TWO_P_, OPT_, REC_, XBAND_ and LINK_ names go down to each picture."),
    (0x002F408C, 0x002FBFFF, MENU, "FREE: behind the longest page. What the race left there is still in it."),
    # name
    (0x00220000, 0x00278B8F, NAME, 'NAMED.BIN: the name entry and the records after a race (the NAMED_ names).'),
    (0x00278B90, 0x00278FFF, NAME, 'FREE: before the picture.'),
    (0x00279000, 0x00280FFF, NAME, "Our picture of the car, from NAME95.BIN. Our code at the end of NAMED.BIN, 00278780 on, reads it here (tools/name_pictures.py)."),
    (0x00281000, 0x002FBFFF, NAME, 'FREE: what the race left there is still in it.'),
    # backup
    (0x00220000, 0x00252433, BACKUP, 'LOGO.DAT, to 00251533, or LOGO2.DAT with the modem: the logos (the LOGO_ and LOGO2_ names).', 'at the logos'),
    (0x00220000, 0x00221AE9, BACKUP, "MES_BG.DAT: the messages' background (the MES_BG_ names).", 'with a message'),
    (0x00240000, 0x00252C93, BACKUP, 'MESn.DAT: the message (the MESn_ names). MES13.DAT is the longest.', 'with a message'),
    (0x00252C94, 0x002FBFFF, BACKUP, 'FREE: behind the files.'),
    (0x00220000, 0x00278FFF, RESULT, 'FREE: this program has its pictures in its own file.'),
    (0x00279000, 0x00288FFF, RESULT, "Our two pictures of cars, from NAME95.BIN, on their way to video memory (tools/name_pictures.py)."),
    (0x00289000, 0x002FBFFF, RESULT, 'FREE: behind them.'),
    (0x00220000, 0x0025C33B, ENDING, 'END_DATA.BIN on its way to video memory.', 'at the start'),
    (0x00220000, 0x0025E7FF, ENDING, "The staff roll's maps (ROLL_MAP), 128 cells a row: credit_pieces go into them, then two layers show them row by row.", 'while it rolls'),
    (0x0025E800, 0x002FBFFF, ENDING, 'FREE: behind the file.'),
    (0x002FC000, 0x002FD731, ALL, 'The settings, results and records that the programs hand to each other: src/shared.s has each by name. Nothing uses 002FC08B, 002FC209 to 002FC20B, 002FC222 to 002FC22E and 002FC239 to 002FC23B, 20 bytes between them.'),
    (0x002FD732, 0x002FD73F, ALL, 'FREE: in the middle of the shared block. The main program clears it at the start, so it stays 0.'),
    (0x002FD740, 0x002FD77F, ALL, "The save's extra part, 64 bytes that go with the records file: the steering models and the EDIT layouts (SHARED_STEERING, SHARED_EDIT_LAYOUTS), to 002FD75F, and Options > ULTIMATE SETTINGS' coach, speed unit, random attract and drones (SHARED_COACH, SHARED_SPEED_UNIT, SHARED_ATTRACT_RANDOM, SHARED_DRONES), to 002FD764. The other 27 are saved too and have no use yet."),
    (0x002FD780, 0x002FFFFF, ALL, "The disc's directory for the file library, 432 entries of 24 bytes (DISC_DIRECTORY)."),
]

HIGH = [
    (0x06000000, 0x06000FFF, ALL, "The BIOS's: the CPUs' tables of interrupts, its routines' addresses (the SYS_ names) and its variables. The slave CPU's stack goes down from its end; the recording saw it reach 06000E88."),
    (0x06001000, 0x06001FFF, ALL, "The master CPU's stack, down from 06002000 (MASTER_STACK). The recording saw it reach 06001D90."),
    (0x06002000, 0x06002EFF, ALL, "The disc's first sectors, which the BIOS reads: Sega's start code."),
    (0x06002F00, 0x06003EFF, ALL, "The modem library, GAMEINFO/XBLIBNET.BIN, with its table of routines at 06002F9C (the XBAND_ names). It is here on every start, modem or not: the disc's first file (0 in the root) writes it behind the start code, DAYT_IP.BIN."),
    (0x06003F00, 0x06003F0B, ALL, "What the slave CPU did: how far its command list goes (SLAVE_LIST_END), and two words for unused code."),
    (0x06003F0C, 0x060050FF, ALL, "The rest of the modem library, to 060050C5. Nothing else in our source uses it."),
    (0x06005100, 0x06005117, ALL, 'What the slave CPU is to do: the routine (SLAVE_ROUTINE), and what the race hands to it.'),
    (0x06005118, 0x060051FF, ALL, 'FREE: before the main program.'),
    (0x06005200, MAIN_END, ALL, "The main program, src/main, with its variables. It stays while the others come and go. In it lie our blocks: vdp1x_block, race_block, crash_screen."),
    (MAIN_END, 0x0601AFFF, ALL, 'FREE: the room the main program can grow in.'),
    (0x0601B000, 0x0601BCFF, ALL, "The VDP1's command list: its first commands (COMMANDS), the screen's clipping and the player's signs."),
    (0x0601BD00, 0x0601BEFF, ALL, 'Its two views, with two players (COMMANDS_VIEW_1, COMMANDS_VIEW_2).'),
    (0x0601BF00, 0x0601BFFF, ALL, 'The grey gouraud tables (GREY_SHADES).'),
    (0x0601C000, 0x06020FFF, ALL, "The master CPU's commands, up to 06020EFF (COMMANDS_MASTER)."),
    (0x06021000, 0x06025FFF, ALL, "The slave CPU's, up to 06025EFF (COMMANDS_SLAVE)."),
    (0x06026000, 0x06026FFF, ALL, "The master's gouraud tables, 8 bytes each (SHADES_MASTER). No model asked for one in the recording."),
    (0x06027000, 0x06027FFF, ALL, "The slave's (SHADES_SLAVE). The same."),
    (0x06028000, PROGRAM_END, ALL, 'The program that is loaded, with its variables (OVERLAY).'),
    # race
    (PROGRAM_END, 0x060577FF, RACE, 'FREE: the room the race can grow in, code and variables together.'),
    (0x06057800, 0x060578BF, RACE, "What the drawing needs, the master CPU's: the lens, the light, the clipping, where the next commands go (RENDER_MASTER)."),
    (0x060578C0, 0x060578FF, RACE, 'FREE: behind it.'),
    (0x06057900, 0x06057A2F, RACE, "The corners of a polygon that the screen's edge cuts, while cut_left_right and cut_top_bottom cut it."),
    (0x06057A30, 0x06057BFF, RACE, 'FREE: behind them.'),
    (0x06057C00, 0x06057CBF, RACE, "The same for the slave CPU (RENDER_SLAVE)."),
    (0x06057CC0, 0x06057CFF, RACE, 'FREE: behind it.'),
    (0x06057D00, 0x06057E2F, RACE, "The slave CPU's cut corners."),
    (0x06057E30, 0x06057FFF, RACE, 'FREE: behind them.'),
    (0x06058000, 0x0605BFFF, RACE, "A model's points as the camera sees them, the master CPU's (POINTS_MASTER)."),
    (0x0605C000, 0x0605FFFF, RACE, "The slave CPU's (POINTS_SLAVE)."),
    (0x06060000, 0x06064FFF, RACE, "The drawing order: 2560 depths of 8 bytes, the first command of the master's list and of the slave's (BUCKETS). The second view's from 06062800."),
    (0x06065000, 0x0606500B, RACE, 'FREE: between the drawing order and its notes.'),
    (0x0606500C, 0x0606500F, RACE, 'Never 0: it stops the search for noted depths (src/race/draw/bucket_scan.s).'),
    (0x06065010, 0x06065A0F, RACE, 'A note for each of the 2560 depths, 1 if it has a command, from either CPU (BUCKET_NOTES).'),
    (0x06065A10, 0x06065FFF, RACE, 'FREE: some of what CCE kept for flags of the depths (BUCKET_FLAGS).'),
    (0x06066000, 0x06068D17, RACE, "Variables of the race that stand apart from its others (`.far` of src/race/race.ld): what a car can knock over, Seaside Galaxy's animals, the pit crew, the start lights, the computer's cars' windows (AI_GLASS_PICTURE), the arcade AI's and, from race_model_ram, the places of the course's models."),
    (0x06068D18, 0x06068FFF, RACE, 'FREE: behind them.'),
    (0x06069000, 0x060EA8B7, RACE, "The models (MODELS), file after file: the course's, its objects', the men of the pit crew, each player's car, the computer's cars. They come to 060EA8B7 on course 2 with DUSA's computer's cars (tools/drone_paint.py), 060E8EE7 with CCE's; the other courses end far before."),
    (0x060EA8B8, 0x060ED0FF, RACE, 'FREE: behind the models of the largest course. On the others there is far more.'),
    (0x060ED100, 0x060FD273, RACE, "Which parts of the course are seen from where, CSn_BLK.BIN (SECTOR_MAP_FILE). Course 2 has the most; the others end before 060F7BB3.", 'up to the end of the course at hand'),
    (0x060FC000, 0x060FD3FF, RACE, "The practice cars of our driving bot, 512 bytes each (src/bot).", "in test builds only, on the short maps"),
    (0x060FD274, 0x060FD3FF, RACE, "FREE: behind the largest map.", 'on course 2'),
    (0x060FD400, 0x060FF9FF, RACE, "The computer's cars, 256 bytes each (AI_CARS): the first 38."),
    (0x060FFA00, 0x060FFAFF, RACE, "The 39th, or player 2's car while it drives itself (AUTOPILOT_2)."),
    (0x060FFB00, 0x060FFBFF, RACE, "Player 1's car while it drives itself (AUTOPILOT_1)."),
    # the others
    (PROGRAM_END, 0x0609FFFF, MENU, 'FREE: the room the menu can grow in.'),
    (PROGRAM_END, 0x060577FF, NAME, 'FREE: the room it can grow in.'),
    (0x06057800, 0x06057CBF, NAME, "What the drawing needs, as in the race: this program draws its letters in 3D (RENDER_MASTER, RENDER_SLAVE, the cut corners between)."),
    (0x06057CC0, 0x06057CFF, NAME, 'FREE: behind it.'),
    (0x06057D00, 0x06057E2F, NAME, "The slave CPU's cut corners. This program draws with the master alone."),
    (0x06057E30, 0x06057FFF, NAME, 'FREE: behind them.'),
    (0x06058000, 0x0605FFFF, NAME, "A model's points (POINTS_MASTER, POINTS_SLAVE). The recording saw it use them up to 06058477."),
    (0x06060000, 0x06064FFF, NAME, 'The drawing order (BUCKETS).'),
    (0x06065000, 0x06068FFF, NAME, 'Whether a depth has anything (BUCKET_FLAGS). Not seen used here.'),
    (0x06069000, 0x0609FFFF, NAME, 'FREE: behind it.'),
    (PROGRAM_END, 0x0609FFFF, BACKUP, 'FREE: the room it can grow in.'),
    (0x060A0000, 0x060A3FFF, MENUS, "The BIOS's backup library, unpacked (BACKUP_LIBRARY). The 16 KB are from Sega's manual."),
    (0x060A4000, 0x060AFFFF, MENU, 'FREE: between the library and the pictures.'),
    (0x060B0000, 0x060E13D7, MENU, "PICS95.BIN (PICS95): the pictures of the cars on DAYTONA USA's bodies, and of src/menu_title.c, then the songs' names for the course select."),
    (0x060E13D8, 0x060FFBFF, MENU, 'FREE: behind them.'),
    (0x060A4000, 0x060FFBFF, ('name', 'backup'), 'FREE: behind the library.'),
    (PROGRAM_END, 0x0609AFFF, RESULT, 'FREE: the room it can grow in. The file fills it with zeros.'),
    (0x0609B000, 0x0609B30F, RESULT, 'Our code and tables for the pictures of the cars (OUR_PICTURES_CODE), at the end of the file. From 0609B300 the name of the picture file.'),
    (0x0609B310, 0x060FFBFF, RESULT, 'FREE: behind the program.'),
    (PROGRAM_END, 0x060FFBFF, ENDING, 'FREE: behind the program.'),
    (0x060FFC00, 0x060FFC0F, ALL, "The main program's list of tasks: the first, the last, how many records and blocks are free (TASK_LIST)."),
    (0x060FFC10, 0x060FFFFF, ALL, 'FREE: behind it, to the end of work RAM.'),
]

SOUND = [
    (0x25A00000, 0x25A003FF, ALL, "The sound CPU's table of interrupts."),
    (0x25A00400, 0x25A00FFF, ALL, "What the main CPU and the driver share: errors (0410, 0416), switches (0480, 0483 mono), the map of the sounds in use (0500, 32 of 8 bytes), eight places for commands (0700, 16 bytes each), what each sequence does (0780), the output's level (0790), the last commands (0800)."),
    (0x25A01000, 0x25A06EFF, ALL, "The driver, SDDRVS.TSK, src/sound. It ends at 25A05F6F; behind that is room to grow."),
    (0x25A06F00, 0x25A06FFF, ALL, "The engines (SOUND_ENGINE): what the race writes for each player, and what was used last."),
    (0x25A07000, 0x25A07FFF, ALL, "The driver's sequences: 8 of 16 channels of 32 bytes."),
    (0x25A08000, 0x25A09FFF, ALL, "The 32 slots of the chip (8000), the queue of MIDI messages (8A00), what goes out (9000), the sequences (9800) and the notes due to end (9C00). The sound CPU's stack goes down from A000, seen as far as 9F00."),
    (0x25A0A000, 0x25A0AFFF, ALL, "The area map of the sound file, which load_sounds writes (SOUND_MAPS), 66 bytes at most. Nothing else is seen to use the rest."),
    (0x25A0B000, 0x25A7FE93, ALL, 'The sound file (SOUND_FILE): DAYTONA.SND and the others for the race, SELECT.SND in the menu, G01.SND to G40.SND, the words for a place. 478,868 bytes each at most.'),
    (0x25A7FE94, 0x25A7FFFF, ALL, 'FREE: behind the largest sound file.'),
]

VDP1 = [
    (0x25C00000, 0x25C0CFFF, ALL, "The command list, as it was made at 0601B000: the master CPU's part, the slave's from 25C06000, and the gouraud tables."),
    (0x25C0D000, 0x25C0D0FF, ALL, 'FREE: behind the list.'),
    (0x25C0D100, 0x25C0E63F, RACE, "The needles of the rev counter, from SCREEN.BIN; the letters of GAME OVER once RESULT.BIN brings them, to 25C0DCFF (GAME_OVER_PICTURES)."),
    (0x25C0E640, 0x25C100FF, RACE, 'FREE: before the textures.'),
    (0x25C10100, 0x25C7E3BB, RACE, "The textures (TEXTURES), file after file as the models are. Course 4 in a linked race with the computer's cars, in DUSA's paint, has the most."),
    (0x25C7E3BC, 0x25C7E7FF, RACE, 'FREE: behind the most textures.'),
    (0x25C7E800, 0x25C7F29F, RACE, "The cars on the map of the course, and pictures of the pit stop, from SCREEN.BIN."),
    (0x25C7F2A0, 0x25C7FFFF, RACE, 'FREE: behind them.'),
    (0x25C0D100, 0x25C7FFFF, NOT_RACE, "FREE: these programs draw with the VDP2 alone, but for the name entry's letters, which have no textures. What the race left there is still in it."),
]

FRAME = [
    (0x25C80000, 0x25CBFFFF, ALL, "The picture that is being drawn, 256 KB; the other one is on the screen, and the chip swaps the two. The CPUs don't write here."),
]

VDP2 = [
    (0x25E00000, 0x25E1FFFF, RACE, "The far background's characters, CSn.BG, from 25E00040: to 25E1FD3F for the largest. In the attract the title's 256 colours of characters."),
    (0x25E20000, 0x25E2C23F, RACE, "The signs' characters (SIGN_CHARS), from SCREEN.BIN; RANK.BIN's or RESULT.BIN's in their time.", 'when no credits run'),
    (0x25E29460, 0x25E3EFFF, RACE, "The letters of the credits, from S_END.BIN, to 25E384BF, and behind them the picture that wipe_in_picture and wipe_in_task build up as it wipes in.", 'for the credits'),
    (0x25E30000, 0x25E30F23, RACE, "The letters of the title, from DEMOTTL.BIN.", 'in the attract'),
    (0x25E2C240, 0x25E3EFFF, RACE, "FREE: behind the signs' characters.", 'when neither credits nor title show'),
    (0x25E3F000, 0x25E3F7FF, RACE, "The far background's scroll, line by line (FAR_BACKGROUND_LINES), with two players."),
    (0x25E3F800, 0x25E3FFFF, RACE, "The hood's (HOOD_LINES), a long a line."),
    (0x25E40000, 0x25E413FF, RACE, "The characters of the starter's board, from SCREEN.BIN.", 'in a race'),
    (0x25E41400, 0x25E5A9FF, RACE, "The hood's characters, 256 colours (HOOD_CHARS). The second player's F600h on, from 25E50A00, to 25E5FFFF.", 'in a race'),
    (0x25E40000, 0x25E5FFFF, RACE, "The title's characters, from DEMOTTL.BIN, and what else our title needs (TITLE_CHARS_2).", 'in the attract'),
    (0x25E5AA00, 0x25E5FFFF, RACE, "The second player's hood, its rest. With one player it is free.", 'in a race'),
    (0x25E60000, 0x25E67FFF, RACE, "NBG0: the far background's map (FAR_BACKGROUND_MAP), four pages of 64 x 64 cells. The files fill them to 25E638FF."),
    (0x25E68000, 0x25E69FFF, RACE, "NBG1: the hood (HOOD_SCREEN)."),
    (0x25E6A000, 0x25E6BFFF, RACE, "NBG2: the signs (HUD_SCREEN)."),
    (0x25E6C000, 0x25E6DFFF, RACE, "NBG3: the starter's board, and the fuel sign with two players (BOARD_SCREEN)."),
    (0x25E6E000, 0x25E7BFFF, RACE, "FREE: behind the maps. The main program clears it once."),
    (0x25E7C000, 0x25E7FFFD, RACE, "Our title's two screens (TITLE_SCREEN_1, TITLE_SCREEN_2) in the attract, else free."),
    (0x25E00000, 0x25E01FFF, MENUS, "The letters and words of the screen at hand (CHARS_TEXT)."),
    (0x25E02000, 0x25E08FFF, MENUS, "More of them; from 25E02000 the seconds while two consoles look for each other (CHARS_LINK_DIGITS)."),
    (0x25E09000, 0x25E09FFF, MENUS, "The select screens' digits (CHARS_DIGITS)."),
    (0x25E0A000, 0x25E0BFFF, MENUS, "The options' rows (CHARS_OPTIONS)."),
    (0x25E0C000, 0x25E0FFFF, MENUS, "What only linked play shows (CHARS_OTHER_CONSOLE)."),
    (0x25E10000, 0x25E17FFF, MENUS, "Player 1's car (CHARS_CAR_1). Its first character stays empty: a layer is cleared with it."),
    (0x25E18000, 0x25E1FFFF, MENUS, "Player 2's car (CHARS_CAR_2)."),
    (0x25E20000, 0x25E2FFFF, MENUS, "The background's characters (CHARS_BACK)."),
    (0x25E30000, 0x25E3FFFF, MENUS, "The backup messages' own background (CHARS_MESSAGE), or the end of a large background."),
    (0x25E40000, 0x25E5FFFF, MENUS, "The second picture's characters, 256 colours: the title, a logo, the course, the car, the controllers (CHARS_PICTURE)."),
    (0x25E20000, 0x25E3E77F, ENDING, "The staff roll's characters, from END_DATA.BIN."),
    (0x25E00000, 0x25E1FFFF, ENDING, 'FREE: before them.'),
    (0x25E3E780, 0x25E3FFFF, ENDING, 'FREE: behind them.'),
    (0x25E40000, 0x25E5DBBF, ENDING, "Its picture's characters, from END_DATA.BIN."),
    (0x25E5DBC0, 0x25E5FFFF, ENDING, 'FREE: behind them.'),
    (0x25E60000, 0x25E63FFF, MENUS + ENDING, "NBG2: the map (MAP_NBG2), and its right half."),
    (0x25E64000, 0x25E67FFF, MENUS + ENDING, "NBG0: the background's map (MAP_NBG0)."),
    (0x25E68000, 0x25E6BFFF, MENUS + ENDING, "NBG3's map (MAP_NBG3)."),
    (0x25E6C000, 0x25E6FFFF, MENUS + ENDING, "NBG1: the second picture's map (MAP_NBG1)."),
    (0x25E70000, 0x25E77FFF, MENU, "The layer of the title's subtitle, src/menu_title.c."),
    (0x25E78000, 0x25E7FFFD, MENU, 'FREE: behind it.'),
    (0x25E70000, 0x25E7FFFD, ('name', 'backup', 'ending'), 'FREE: behind the maps.'),
    (0x25E00000, 0x25E1FFFF, RESULT, "The characters of the result: letters, digits, WINNER and LOSER. The one at 25E01DE0 stays empty (BLANK_CELL)."),
    (0x25E20000, 0x25E23FFF, RESULT, "NBG1's map (PAGES_NBG1)."),
    (0x25E24000, 0x25E27FFF, RESULT, "NBG2's (PAGES_NBG2)."),
    (0x25E28000, 0x25E3FFFF, RESULT, 'FREE: behind it.'),
    (0x25E40000, 0x25E43FFF, RESULT, "NBG3's, the cars (PAGES_NBG3)."),
    (0x25E44000, 0x25E47FFF, RESULT, "NBG0's (PAGES_NBG0)."),
    (0x25E48000, 0x25E5FFFF, RESULT, "FREE: behind the maps."),
    (0x25E60000, 0x25E6B07F, RESULT, "The characters of the cars' pictures and of the large words, 256 colours."),
    (0x25E6B080, 0x25E7FFFD, RESULT, 'FREE: behind them.'),
    (0x25E7FFFE, 0x25E7FFFF, ALL, "The colour behind everything (BACK_COLOUR)."),
]

COLOUR = [
    (0x25F00000, 0x25F007FF, NOT_RACE, "The colours of the screen at hand: banks of 16, or 256 for a large picture. Each file brings its own."),
    (0x25F00800, 0x25F00FFF, NOT_RACE, 'FREE: no file and no code of these programs writes here.'),
    (0x25F00000, 0x25F0003F, RACE, "The boot's and the crash screen's text (first 16), the starter's board (0020)."),
    (0x25F00040, 0x25F001DF, RACE, 'FREE: between them.'),
    (0x25F001E0, 0x25F001FF, RACE, "The title's letters, in the attract."),
    (0x25F00200, 0x25F003FF, RACE, "The far background's 256."),
    (0x25F00400, 0x25F005FF, RACE, "The signs' 16 banks of 16."),
    (0x25F00600, 0x25F007FF, RACE, "The hoods', 128 a player (HOOD_COLOURS); in the attract the title's 256."),
    (0x25F00800, 0x25F009FF, RACE, "The same at half their brightness (HOOD_COLOURS_DARK)."),
    (0x25F00A00, 0x25F00DFF, RACE, 'FREE: no file and no code of the race writes here.'),
    (0x25F00E00, 0x25F00EBF, RACE, "Of the VDP1's pictures that have a palette: the pit stop's and the map's (0E00), the needles' and GAME OVER's (0E80)."),
    (0x25F00EC0, 0x25F00FFF, RACE, 'FREE: behind them. The textures carry their own colours.'),
]

REGIONS = [
    (('Work RAM low', 0x00200000, 0x002FFFFF), LOW),
    (('Work RAM high', 0x06000000, 0x060FFFFF), HIGH),
    (("The sound CPU's memory", 0x25A00000, 0x25A7FFFF), SOUND),
    (("The VDP1's memory", 0x25C00000, 0x25C7FFFF), VDP1),
    (("The VDP1's picture", 0x25C80000, 0x25CBFFFF), FRAME),
    (("The VDP2's memory", 0x25E00000, 0x25E7FFFF), VDP2),
    (("The VDP2's colours", 0x25F00000, 0x25F00FFF), COLOUR),
]

# Files that lie in work RAM as they come from the disc: where, and the last byte the map gives them.
FILES = {'CS2_COL.BIN': (0x00220000, 0x002AA575), 'CS1_COL.BIN': (0x00220000, 0x002AA575),
         'DEMOTTL.BIN': (0x00220000, 0x0027893F), 'RESULT.BIN': (0x002B0000, 0x002BAE5F),
         'S_END.BIN': (0x002B0000, 0x002C0477), 'XBERR.BIN': (0x002BB000, 0x002C0DB3),
         'CMVDATA.BIN': (0x002DC000, 0x002E0FFF), 'OTLINE2.BIN': (0x002F4000, 0x002F8347),
         'CS2_BLK.BIN': (0x060ED100, 0x060FD273), 'CS2_1.BLK': (0x060ED100, 0x060FD273),
         'TITLED.BIN': (0x00220000, 0x002488D7), 'START1.BIN': (0x00220000, 0x00233F63),
         'LINK.DAT': (0x00250000, 0x002F408B), 'XBANDISE.DAT': (0x00250000, 0x002F408B),
         'NAMED.BIN': (0x00220000, 0x00278B8F), 'LOGO2.DAT': (0x00220000, 0x00252433),
         'MES_BG.DAT': (0x00220000, 0x00221AE9), 'MES13.DAT': (0x00240000, 0x00252C93),
         'END_DATA.BIN': (0x00220000, 0x0025C33B), 'PICS95.BIN': (0x060B0000, 0x060E13D7),
         'DAYTONA.SND': (0x25A0B000, 0x25A7FE93)}

# Room inside the programs' own files: a label, and what lies between it and the next one.
INSIDE = [('menu', 'records_window_bottom', 2, 'nothing leads to it, and the recording saw it only cleared (clear_variables)'),
          ('menu', 'course_ticks_unused', 2, 'the same'),
          ('backup', 'colour_cycles_1', 0, 'colour cycles that only unused functions fill; message_step has its variables at the end of it'),
          ('main', 'free_blocks', 0, 'the list of free blocks, which nothing takes'),
          ]

# Room inside the programs' own files: a label, how many bytes it keeps, and what lies behind it up to the next one.
INSIDE = [('race', 'program_end', 0, 'Free: room for code. The variables behind it stay where they are until it is full (src/race/race.ld).'),
          ('menu', 'records_window_bottom', 2, 'Nothing leads here. The recording saw it cleared when the menu starts and never read.'),
          ('menu', 'course_ticks_unused', 2, 'The same.'),
          ('backup', 'colour_cycles_1', 0, 'Colour cycles that only unused functions fill.'),
          ('main', 'free_blocks', 0, 'The list of free blocks. tasks_init fills it, and nothing takes a block.')]

HEAD = """# The map of RAM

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
  an emulator and not a Saturn, and play over the modem was not tested."""

NOTES = {
    'Work RAM low': '1 MB, slow. The main program clears only the shared block, at the start. Everything else is written over by what comes next.',
    'Work RAM high': "1 MB, fast: all code runs here.",
    "The sound CPU's memory": '512 KB. Its places are named at the top of src/sound/sound.s, at their address in the sound CPU, which is without the 25A.',
    "The VDP1's memory": '512 KB: the chip that draws the 3D.',
    "The VDP2's memory": '512 KB: the chip that shows flat layers, NBG0 to NBG3. A layer has a map of cells, and the cells are numbers of 8 x 8 characters.',
    "The VDP2's colours": '2048 colours, a word each.',
}
INTRO = {'UNEXPLAINED:': 'Places something uses, and we do not know what for.',
         'FREE:': "Nothing in the source uses these, and the recording saw nothing use them. A place that is free in one program can be in use in another. What only stays in place, such as the race's recording while the name entry runs, is not listed here."}

OPEN = """## What is not settled

- **The modem library**, 06002F9C on: its 23 routines are called by address, and
  what 06002FF4 does is not known (XBAND_2FF4).
- **The gouraud tables of both CPUs**, 06026000 to 06027FFF: the code makes room for them, and no model of the recording used one.
- **Pictures nothing shows**, in files that are loaded anyway: in SCREEN.BIN the mph sign, the words TOTALTIME and TRAFFIC, and
  two unnamed groups at SIGNS + 722h and + 966h; in RESULT.BIN the course names, the place words, COURSE RECORD, FASTEST LAP, LAP TIME and REPLAY YES NO.
- **Two reads of a FREE byte**, 060051AB and 06057F6C, both by the second CPU in a two-player race where a camera had left the
  course's map. Its drawing code then follows an address that is none (camera_block finds no sector)."""
