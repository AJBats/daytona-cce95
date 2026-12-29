/* The race program's places in memory, besides its variables (ram.s) and those of src/memory.s. */

/* ---- Work RAM low ---- */
    .set RACE_RECORDING, 0x00200000  /* the race as it was driven, for the replay and the ghost, up to DISC_GHOST. l: 1 when it can be used */
    .set RACE_RECORDING_SIZE, RACE_RECORDING + 4  /* l: its bytes, 20 of them this head, in which PLAYER_CONFIG's twelve are at + 8 */
    .set RACE_RECORDING_DATA, RACE_RECORDING + 20
/* The ground, CSn_COL.BIN, in place of whatever was read to LOAD_PLACE before. */
    .set GROUND, LOAD_PLACE  /* the grid of the lower level */
    .set GROUND_UPPER, GROUND + 0x4000  /* of the upper level, where one road crosses another */
    .set GROUND_PIECES, GROUND + 0x8000  /* the pieces of road, 52 bytes each */
    .set SCREEN_FILE, 0x002B0000  /* where RESULT.BIN and S_END.BIN are read, to be handed out */
    .set LINK_ERROR_PICTURES, 0x002BB000  /* XBERR.BIN, read only with the modem. It begins with five addresses: the characters, the maps of the messages (the CD door, reset, trouble on the line), the colours */
/* 002DC000 to 002E0FFF is CMVDATA.BIN, the tuning, src/tuning. */
/* What SCREEN.BIN puts in work RAM for the race: the signs' maps, w a cell. RANK.BIN and S_END.BIN bring others there. */
    .set SIGNS, 0x002E1000
    .set SIGN_LAP_DIGITS, SIGNS + 0x000  /* 1 x 2 cells a digit */
    .set SIGN_LAP_WORD, SIGNS + 0x028  /* 4 x 1: LAP */
    .set SIGN_LAP_SLASH, SIGNS + 0x030  /* 2 x 2 */
    .set SIGN_POSITION_WORD, SIGNS + 0x038  /* 7 x 1: POSITION */
    .set SIGN_AUTO_WORD, SIGNS + 0x046  /* 5 x 1: AUTO */
    .set SIGN_GEAR_BRACKET_LEFT, SIGNS + 0x050  /* 1 x 1 */
    .set SIGN_GEAR_BRACKET_RIGHT, SIGNS + 0x052  /* 1 x 1 */
    .set SIGN_SHIFT_WORD, SIGNS + 0x054  /* 5 x 1: SHIFT */
    .set SIGN_GEAR_DIGITS, SIGNS + 0x05E  /* 1 to 4 */
    .set SIGN_REV_COUNTER, SIGNS + 0x066  /* 18 x 3: the arc of the rev counter */
    .set SIGN_POSITION_SLASH, SIGNS + 0x14A  /* 2 x 3 */
    .set SIGN_CLOCK_DIGITS, SIGNS + 0x156  /* 2 x 2 a digit */
    .set SIGN_SPEED_DIGITS, SIGNS + 0x1A6  /* 2 x 2 a digit */
    .set SIGN_KMH, SIGNS + 0x1F6  /* 3 x 2: km/h */
    .set SIGN_MPH, SIGNS + 0x202  /* 3 x 2: mph (speed_unit.s) */
    .set SIGN_LIST_DIGITS, SIGNS + 0x20E  /* 1 x 1 a digit, white */
    .set SIGN_TIME_DIGITS_YELLOW, SIGNS + 0x222  /* 1 x 1 a digit */
    .set SIGN_TIME_DIGITS_RED, SIGNS + 0x236  /* 1 x 1 a digit */
    .set SIGN_TIME_BLANK, SIGNS + 0x24A
    .set SIGN_MINUTE_YELLOW, SIGNS + 0x24C  /* ' */
    .set SIGN_SECOND_YELLOW, SIGNS + 0x24E  /* '' */
    .set SIGN_MINUTE_RED, SIGNS + 0x250  /* ' */
    .set SIGN_SECOND_RED, SIGNS + 0x252  /* '' */
    .set SIGN_CONDITION_WORD, SIGNS + 0x254  /* 7 x 1: CONDITION */
    .set SIGN_CAR_BOX, SIGNS + 0x262  /* 9 x 7: the box of the car's condition */
    .set SIGN_GEAR_LIGHT_BLUE, SIGNS + 0x2E0  /* 1 x 1 */
    .set SIGN_GEAR_LIGHT_RED, SIGNS + 0x2E2  /* 1 x 1 */
    .set SIGN_PAUSE_EXIT, SIGNS + 0x2E4  /* 11 x 2: EXIT? */
    .set SIGN_PAUSE_YES, SIGNS + 0x310  /* 11 x 2 */
    .set SIGN_PAUSE_NO, SIGNS + 0x33C
    .set SIGN_PAUSE_RESTART, SIGNS + 0x368
    .set SIGN_PAUSE_YES_LIT, SIGNS + 0x394
    .set SIGN_PAUSE_NO_LIT, SIGNS + 0x3C0
    .set SIGN_PAUSE_RESTART_LIT, SIGNS + 0x3EC
    .set SIGN_TIME_EXTENSION, SIGNS + 0x418  /* 17 x 2: TIME EXTENSION!! */
    .set SIGN_LAP_TIME_SIGN, SIGNS + 0x45C  /* 5 x 2: LAP TIME */
    .set SIGN_BEST_LAP_SIGN, SIGNS + 0x470  /* 5 x 2: BEST LAP */
    .set SIGN_BIG_DIGITS, SIGNS + 0x484  /* 2 x 2 a digit */
    .set SIGN_BIG_MINUTE, SIGNS + 0x4D4  /* 2 x 2: ' */
    .set SIGN_BIG_SECOND, SIGNS + 0x4DC  /* 2 x 2: '' */
    .set SIGN_MEDIUM_DIGITS_RED, SIGNS + 0x4EC  /* 1 x 2 a digit, then ' and '' */
    .set SIGN_MEDIUM_DIGITS_YELLOW, SIGNS + 0x51C  /* 1 x 2 a digit */
    .set SIGN_BEST_LAP_WORD, SIGNS + 0x544  /* 7 x 1: BEST LAP */
    .set SIGN_LAP_TIME_WORD, SIGNS + 0x552  /* 7 x 1: LAP TIME */
    .set SIGN_SECTION_LAP_WORD, SIGNS + 0x560  /* 9 x 1: SECTION LAP */
    .set SIGN_COURSE_RECORD_WORD, SIGNS + 0x572  /* 10 x 1: COURSE RECORD */
    .set SIGN_FASTEST_LAP_WORD, SIGNS + 0x586  /* 10 x 1: FASTEST LAP */
    .set SIGN_TOTAL_TIME_WORD, SIGNS + 0x59A  /* 10 x 1: TOTAL TIME */
    .set SIGN_TIME_DIFF_WORD, SIGNS + 0x5AE  /* 7 x 1: TIME DIFF. TOTALTIME and TRAFFIC follow, unused */
    .set SIGN_PLUS_SIGN, SIGNS + 0x5DA  /* 2 x 2 */
    .set SIGN_MINUS_SIGN, SIGNS + 0x5E2  /* 2 x 2 */
    .set SIGN_PIT_WORK_SIGN, SIGNS + 0x5EA  /* 15 x 3: PIT WORK! */
    .set SIGN_REVERSE_SIGN, SIGNS + 0x644  /* 14 x 3: REVERSE */
    .set SIGN_REPLAY_SIGN, SIGNS + 0x698  /* 13 x 3: REPLAY */
    .set SIGN_SEC_WORD, SIGNS + 0x6E6  /* 3 x 2: sec */
    .set SIGN_LEAD_DIGITS, SIGNS + 0x6F2  /* 2 x 2 a digit, 1 to 6. A sign of 14 x 14 and more follow, unused */
    .set SIGN_GO_SIGN, SIGNS + 0x8A2  /* 14 x 7: GO! */
    .set SIGN_WINNER_SIGN, SIGNS + 0x11BE  /* 22 x 5: WINNER!! */
    .set SIGN_LOSER_SIGN, SIGNS + 0x129A  /* 22 x 5: LOSER!! */
    .set SIGN_PLACE_BOX, SIGNS + 0x1376  /* 5 x 5: a box, with two players */
    .set SECOND_HOOD_MAP, 0x002E2780  /* with two players the second player's hood; in the attract our src/attract.c is there */
    .set PIT_CREW_MOTIONS, 0x002E3AC0  /* SCREEN.BIN's, for the pit stop, up to 002F2C3B: the men's movements */
/* What RESULT.BIN puts there instead once the race is over. */
    .set RESULT_RESULTS, PIT_CREW_MOTIONS + 0x000  /* 25 x 4: RESULTS */
    .set RESULT_CONGRATULATIONS, PIT_CREW_MOTIONS + 0x0C8  /* 42 x 5: Congratulations! */
    .set RESULT_TOTAL_TIME, PIT_CREW_MOTIONS + 0x26C  /* 12 x 2: TOTAL TIME */
    .set RESULT_BEST_LAP, PIT_CREW_MOTIONS + 0x29C  /* 10 x 2: BEST LAP. More words follow, unused */
    .set RESULT_PLACE_DIGITS, PIT_CREW_MOTIONS + 0x36C  /* 7 x 8 a digit */
    .set RESULT_ST, PIT_CREW_MOTIONS + 0x7CC  /* for 1st */
    .set RESULT_ND, PIT_CREW_MOTIONS + 0x7F4  /* for 2nd */
    .set RESULT_RD, PIT_CREW_MOTIONS + 0x82C  /* for 3rd */
    .set RESULT_TH, PIT_CREW_MOTIONS + 0x85C  /* for the others */
    .set RESULT_MINUTE, PIT_CREW_MOTIONS + 0x884  /* 1 x 2: ' */
    .set RESULT_SECOND, PIT_CREW_MOTIONS + 0x888  /* 1 x 2: '' */
    .set RESULT_DIGITS, PIT_CREW_MOTIONS + 0x88C  /* 1 x 2 a digit */
    .set RESULT_DASH, PIT_CREW_MOTIONS + 0x8B4  /* 1 x 2: - */
    .set HOOD_MAP, 0x002F2CC0  /* the hood's maps, 44 x 14 cells a lean of it */
    .set AI_PATHS, 0x002F4000  /* OTLINEn.BIN: the computer's cars' paths. It begins with where each part is */

/* ---- Work RAM high ---- */
    .set SECTOR_MAP_FILE, 0x060ED100  /* CSn_BLK.BIN: which parts of the course are seen from where */
    .set AI_CARS, 0x060FD400  /* the computer's cars, 256 bytes each, up to 39 */
    .set AUTOPILOT_2, AI_CARS + 0x2600  /* the 39th: player 2's car while it drives itself */
    .set AUTOPILOT_1, AI_CARS + 0x2700  /* the 40th place: player 1's */

/* ---- The VDP1's memory ---- */
    .set GAME_OVER_PICTURES, VDP1_VRAM + 0xD100  /* their pictures, from RESULT.BIN */
    .set TEXTURES, VDP1_VRAM + 0x10100  /* the course's, the objects' and the cars' textures, file after file */

/* ---- The VDP2's memory ----
 * 25E00040 the far background's characters, 25E20040 the signs', 25E40040 the title's and from HOOD_CHARS the hood's. */
    .set HOOD_CHARS, VDP2_VRAM + 0x41400  /* 256-colour characters; the second player's F600h on */
    .set SIGN_CHARS, VDP2_VRAM + 0x20000  /* the signs' characters */
    .set FAR_BACKGROUND_LINES, VDP2_VRAM + 0x3F000  /* the far background's scroll line by line, with two players */
    .set HOOD_LINES, VDP2_VRAM + 0x3F800  /* the hood's, l a line */
    .set FAR_BACKGROUND_MAP, VDP2_VRAM + 0x60000  /* NBG0: four pages of 64 x 64 cells */
    .set HOOD_SCREEN, VDP2_VRAM + 0x68000  /* NBG1 */
    .set HUD_SCREEN, VDP2_VRAM + 0x6A000  /* NBG2: the signs. A row is 80h bytes, a cell 2 */
    .set BOARD_SCREEN, VDP2_VRAM + 0x6C000  /* NBG3: the start's sign, and the fuel sign with two players */
    .set TITLE_CHARS_2, VDP2_VRAM + 0x5E000  /* src/race/attract/title.s's own places */
    .set TITLE_SCREEN_1, VDP2_VRAM + 0x7C000
    .set TITLE_SCREEN_2, VDP2_VRAM + 0x7E000
    .set HOOD_COLOURS, COLOUR_RAM + 0x600  /* 128 colours a hood */
    .set HOOD_COLOURS_DARK, COLOUR_RAM + 0x800  /* the same at half their brightness, for under a roof */
