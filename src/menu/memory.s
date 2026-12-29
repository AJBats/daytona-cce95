/* The menu program's places in memory, besides its variables and those of src/memory.s: the parts of the picture files it reads.
 * The files hold a size behind the characters it counts, then the map, then the colours; w a cell and a colour. What each one shows was seen by drawing it. */

    .set MODE_FILE, 0x00250000  /* where the chosen mode's file is read */
    .set PICS95, 0x060B0000  /* PICS95.BIN, the pictures of menu_title.c and of the cars on DUSA's bodies */

/* TITLED.BIN: the title screen, the menu of six and the letters. */
    .set TITLED, LOAD_PLACE
    .set TITLED_TITLE_SIZE, TITLED + 0x18140  /* l: the bytes of the title picture's characters, which begin the file */
    .set TITLED_TITLE_MAP, TITLED + 0x18144  /* 88 x 56 cells */
    .set TITLED_TITLE_COLOURS, TITLED + 0x1A7C4  /* 256 colours */
    .set TITLED_MODES_CHARS, TITLED + 0x1A9C4  /* characters of the six words */
    .set TITLED_MODES_SIZE, TITLED + 0x1EC64  /* l: their bytes */
    .set TITLED_ARCADE_MAP, TITLED + 0x1EC68  /* 53 x 3 cells: ARCADE */
    .set TITLED_RECORDS_MAP, TITLED + 0x1EDA6  /* RECORDS */
    .set TITLED_TWO_PLAYER_MAP, TITLED + 0x1EEE4  /* 2PLAYER BATTLE */
    .set TITLED_TIME_ATTACK_MAP, TITLED + 0x1F022  /* TIME ATTACK */
    .set TITLED_OPTIONS_MAP, TITLED + 0x1F160  /* OPTIONS */
    .set TITLED_LINK_MAP, TITLED + 0x1F29E  /* LINK BATTLE */
    .set TITLED_MODES_COLOURS, TITLED + 0x1F372  /* 16 colours. LINK_MAP's last row would begin 6 bytes before it and run on into it */
    .set TITLED_LETTERS_MAP, TITLED + 0x210B8  /* 3 x 2 cells a letter, 80 to a row of the table */
    .set TITLED_LETTERS_COLOURS, TITLED + 0x21298  /* 16 colours */
    .set TITLED_PRESS_START_CHARS, TITLED + 0x212B8  /* characters of Press Start Button */
    .set TITLED_PRESS_START_SIZE, TITLED + 0x221D8  /* l: their bytes */
    .set TITLED_PRESS_START_MAP, TITLED + 0x221DC  /* 30 x 4 cells */
    .set TITLED_PRESS_START_COLOURS, TITLED + 0x222CC  /* 16 colours */
    .set TITLED_OUR_CODE, TITLED + 0x22300  /* src/menu_title.c, added behind the file: three ways in, 8 bytes apart */

/* REC.DAT: the records. */
    .set REC, MODE_FILE
    .set REC_BACK_SIZE, REC + 0x12100  /* l: the bytes of the background's characters, which begin the file */
    .set REC_BACK_MAP, REC + 0x12104  /* 88 x 56 cells */
    .set REC_BACK_COLOURS, REC + 0x14784  /* 256 colours */
    .set REC_CHARS, REC + 0x14984  /* characters of the words, digits and cars */
    .set REC_CHARS_SIZE, REC + 0x1FC44  /* l: their bytes */
    .set REC_ARCADE_MAP, REC + 0x1FE34  /* 24 x 3 cells: Arcade */
    .set REC_TIME_ATTACK_MAP, REC + 0x1FEC4  /* Time Attack */
    .set REC_THREE_SEVEN_MAP, REC + 0x1FF54  /* Three Seven Speedway */
    .set REC_DINOSAUR_MAP, REC + 0x1FFE4  /* Dinosaur Canyon */
    .set REC_SEA_SIDE_MAP, REC + 0x20074  /* Sea-Side Street Galaxy */
    .set REC_DESERT_MAP, REC + 0x20104  /* Desert City */
    .set REC_NATIONAL_MAP, REC + 0x20194  /* National Park Speedway */
    .set REC_AT_MAP, REC + 0x20224  /* 3 x 3 cells: AT */
    .set REC_MT_MAP, REC + 0x20236  /* MT */
    .set REC_MIRROR_MARK_MAP, REC + 0x20248  /* a mark of 2 x 3 cells, for a mirrored course by its use */
    .set REC_NORMAL_MAP, REC + 0x20254  /* 24 x 3 cells: Normal */
    .set REC_GRAND_PRIX_MAP, REC + 0x202E4  /* Grandprix */
    .set REC_ENDURANCE_MAP, REC + 0x20374  /* Endurance */
    .set REC_FASTEST_LAP_MAP, REC + 0x20404  /* 21 x 4 cells: FASTEST LAP */
    .set REC_FASTEST_SECTION_MAP, REC + 0x204AC  /* 35 x 4: FASTEST SECTION LAP */
    .set REC_TOTAL_MAP, REC + 0x205C4  /* 8 x 3: TOTAL */
    .set REC_PRESS_C_MAP, REC + 0x205F4  /* 19 x 4: PRESS C BUTTON FOR REPLAY */
    .set REC_PRESS_A_BACK_MAP, REC + 0x2068C  /* 21 x 2: an arrow left, PRESS A BUTTON */
    .set REC_PRESS_A_ON_MAP, REC + 0x206E0  /* 21 x 2: PRESS A BUTTON, an arrow right */
    .set REC_X_UP_Z_DOWN_MAP, REC + 0x20734  /* 14 x 4: X-UP, Z-DOWN */
    .set REC_DIGITS_MAP, REC + 0x207A4  /* 3 x 2 cells a digit */
    .set REC_BALANCE_MAP, REC + 0x20834  /* 5 x 3 cells: its small picture */
    .set REC_GALLOP_MAP, REC + 0x20852  /* 5 x 3 cells: its small picture */
    .set REC_HORNET_MAP, REC + 0x20870  /* 5 x 3 cells: its small picture */
    .set REC_MAGIC_MAP, REC + 0x2088E  /* 5 x 3 cells: its small picture */
    .set REC_MAX_MAP, REC + 0x208AC  /* 5 x 3 cells: its small picture */
    .set REC_ORIOLE_MAP, REC + 0x208CA  /* 5 x 3 cells: its small picture */
    .set REC_PHOENIX_MAP, REC + 0x208E8  /* 5 x 3 cells: its small picture */
    .set REC_WOLF_MAP, REC + 0x20906  /* 5 x 3 cells: its small picture */
    .set REC_HORSE_1_MAP, REC + 0x20924  /* 5 x 3 cells: its small picture */
    .set REC_HORSE_2_MAP, REC + 0x20942  /* 5 x 3 cells: its small picture */
    .set REC_DAYTONA_MAP, REC + 0x20960  /* 5 x 3 cells: its small picture */
    .set REC_COLOURS_0, REC + 0x2097E  /* 16 colours */
    .set REC_COLOURS_1, REC + 0x2099E  /* 16 colours */
    .set REC_COLOURS_2, REC + 0x209BE  /* 16 colours */
    .set REC_COLOURS_3, REC + 0x209DE  /* 16 colours */
    .set REC_COLOURS_4, REC + 0x209FE  /* 16 colours */
    .set REC_COLOURS_5, REC + 0x20A1E  /* 16 colours */
    .set REC_COLOURS_6, REC + 0x20A3E  /* 16 colours */
    .set REC_COLOURS_7, REC + 0x20A5E  /* 16 colours */
    .set REC_COLOURS_8, REC + 0x20A7E  /* 16 colours */
    .set REC_COLOURS_9, REC + 0x20A9E  /* 16 colours */
    .set REC_COLOURS_10, REC + 0x20ABE  /* 16 colours */
    .set REC_COLOURS_11, REC + 0x20ADE  /* 16 colours */
    .set REC_COLOURS_12, REC + 0x20AFE  /* 16 colours */
    .set REC_COLOURS_13, REC + 0x20B1E  /* 16 colours */
    .set REC_SEA_SIDE_PICTURE_CHARS, REC + 0x20B40  /* 256-colour characters of the course's picture */
    .set REC_SEA_SIDE_PICTURE_SIZE, REC + 0x23100  /* l: their bytes */
    .set REC_SEA_SIDE_PICTURE_MAP, REC + 0x23104  /* its cells */
    .set REC_DINOSAUR_PICTURE_CHARS, REC + 0x233B0  /* 256-colour characters of the course's picture */
    .set REC_DINOSAUR_PICTURE_SIZE, REC + 0x264B0  /* l: their bytes */
    .set REC_DINOSAUR_PICTURE_MAP, REC + 0x264B4  /* its cells */
    .set REC_THREE_SEVEN_PICTURE_CHARS, REC + 0x26774  /* 256-colour characters of the course's picture */
    .set REC_THREE_SEVEN_PICTURE_SIZE, REC + 0x292F4  /* l: their bytes */
    .set REC_THREE_SEVEN_PICTURE_MAP, REC + 0x292F8  /* its cells */
    .set REC_NATIONAL_PICTURE_CHARS, REC + 0x29534  /* 256-colour characters of the course's picture */
    .set REC_NATIONAL_PICTURE_SIZE, REC + 0x2BC74  /* l: their bytes */
    .set REC_NATIONAL_PICTURE_MAP, REC + 0x2BC78  /* its cells */
    .set REC_DESERT_PICTURE_CHARS, REC + 0x2BE5C  /* 256-colour characters of the course's picture */
    .set REC_DESERT_PICTURE_SIZE, REC + 0x2E71C  /* l: their bytes */
    .set REC_DESERT_PICTURE_MAP, REC + 0x2E720  /* its cells */
    .set REC_COURSES_COLOURS, REC + 0x2E9B4  /* 256 colours for the five */

/* OPT.DAT: the options. */
    .set OPT, MODE_FILE
    .set OPT_BACK_SIZE, OPT + 0x12280  /* l: the bytes of the background's characters, which begin the file */
    .set OPT_BACK_MAP, OPT + 0x12284  /* 88 x 56 cells */
    .set OPT_BACK_COLOURS, OPT + 0x14904  /* 256 colours */
    .set OPT_ROWS_CHARS, OPT + 0x14B04  /* characters of the options' rows */
    .set OPT_ROWS_SIZE, OPT + 0x1C164  /* l: their bytes */
    .set OPT_SOUND_CHARS, OPT + 0x1C8FA  /* characters of the sound page */
    .set OPT_SOUND_SIZE, OPT + 0x319DC  /* l: their bytes */
    .set OPT_TESTS_CHARS, OPT + 0x33420  /* characters of the sound test's names, the first set */
    .set OPT_TESTS_SIZE, OPT + 0x3A7A0  /* l: their bytes */
    .set OPT_TESTS_2_CHARS, OPT + 0x3B43A  /* the second set */
    .set OPT_TESTS_2_SIZE, OPT + 0x4439C  /* l: their bytes */
    .set OPT_KEYS_CHARS, OPT + 0x44E30  /* characters of the buttons' words */
    .set OPT_KEYS_SIZE, OPT + 0x46D70  /* l: their bytes */
    .set OPT_ACCEL_MAP, OPT + 0x46D74  /* 10 x 3 cells: ACCEL */
    .set OPT_BRAKE_MAP, OPT + 0x46DB0  /* BRAKE */
    .set OPT_VIEW_DOWN_MAP, OPT + 0x46DEC  /* VIEW DOWN */
    .set OPT_NOT_USED_MAP, OPT + 0x46E28  /* NOT USED */
    .set OPT_SHIFT_DOWN_MAP, OPT + 0x46E64  /* SHIFT DOWN */
    .set OPT_SHIFT_UP_MAP, OPT + 0x46EA0  /* SHIFT UP */
    .set OPT_VIEW_UP_MAP, OPT + 0x46EDC  /* VIEW UP */
    .set OPT_GEAR_1_MAP, OPT + 0x46F18  /* GEAR 1 */
    .set OPT_GEAR_2_MAP, OPT + 0x46F54  /* GEAR 2 */
    .set OPT_GEAR_3_MAP, OPT + 0x46F90  /* GEAR 3 */
    .set OPT_GEAR_4_MAP, OPT + 0x46FCC  /* GEAR 4 */
    .set OPT_VIEW_1_MAP, OPT + 0x47008  /* VIEW 1 */
    .set OPT_VIEW_2_MAP, OPT + 0x47044  /* VIEW 2 */
    .set OPT_VIEW_3_MAP, OPT + 0x47080  /* VIEW 3 */
    .set OPT_VIEW_4_MAP, OPT + 0x470BC  /* VIEW 4 */
    .set OPT_TYPES_CHARS, OPT + 0x470F8  /* characters of the players and TYPE A to E */
    .set OPT_TYPES_SIZE, OPT + 0x48F98  /* l: their bytes */
    .set OPT_PLAYER_1_MAP, OPT + 0x48F9C  /* 10 x 3 cells: PLAYER 1 */
    .set OPT_PLAYER_2_MAP, OPT + 0x48FD8  /* PLAYER 2; TYPE A to E follow */
    .set OPT_KEY_CONFIG_MAP, OPT + 0x49104  /* 26 x 5: KEY CONFIG */
    .set OPT_SOUND_WORD_CHARS, OPT + 0x49208  /* characters of the sound page's heading */
    .set OPT_SOUND_WORD_SIZE, OPT + 0x49AC8  /* l: their bytes */
    .set OPT_SOUND_WORD_MAP, OPT + 0x49ACC  /* 15 x 5: SOUND */
    .set OPT_COLOURS_0, OPT + 0x49B62  /* 16 colours */
    .set OPT_COLOURS_1, OPT + 0x49B82  /* 16 colours */
    .set OPT_COLOURS_2, OPT + 0x49BA2  /* 16 colours */
    .set OPT_COLOURS_3, OPT + 0x49BC2  /* 16 colours */
    .set OPT_PADS_CHARS, OPT + 0x49BE4  /* 256-colour characters of the controllers */
    .set OPT_PADS_SIZE, OPT + 0x5C364  /* l: their bytes */
    .set OPT_PAD_13_MAP, OPT + 0x5C368  /* 32 x 20 cells: the controller of type 13 or 15 */
    .set OPT_PAD_16_MAP, OPT + 0x5C868  /* of type 16 */
    .set OPT_PAD_02_MAP, OPT + 0x5CD68  /* of type 02, the usual pad */
    .set OPT_PADS_COLOURS, OPT + 0x5D268  /* 256 colours */
    .set OPT_OUR_CODE, OPT + 0x5D468  /* tools/options_sound.py's, added behind the file: light_rows, then sound_page_code */
    .set OPT_OUR_CODE_SOUND, OPT + 0x5D46C  /* its second way in */
    .set OPT_OUR_SONG_NAMES, OPT + 0x5D470  /* its songs, 8 bytes each */
    .set OPT_OUR_SONG_TRACKS, OPT + 0x5D5F0  /* its songs' tracks, a byte a song */
    .set OPT_OUR_KEYS_CODE, OPT + 0x61000  /* tools/options_keys.py's, two ways in */
    .set OPT_OUR_KEYS_CODE_2, OPT + 0x61004  /* the second */
    .set OPT_ULTIMATE, OPT + 0x63000  /* tools/options_ultimate.py's: the ULTIMATE SETTINGS page's rows and words */

/* ARC.DAT, TA.DAT, TWO_P.DAT, LINK.DAT and XBANDISE.DAT: the select screens. Up to 002C25EB the five are laid out alike. */
    .set SELECT, MODE_FILE
    .set SELECT_SEA_SIDE_SIZE, SELECT + 0x06DC2  /* w: their bytes */
    .set SELECT_SEA_SIDE_MAP, SELECT + 0x06DC4  /* its cells */
    .set SELECT_DINOSAUR_CHARS, SELECT + 0x07454  /* 256-colour characters of the course's picture */
    .set SELECT_DINOSAUR_SIZE, SELECT + 0x10D16  /* w: their bytes */
    .set SELECT_DINOSAUR_MAP, SELECT + 0x10D18  /* its cells */
    .set SELECT_THREE_SEVEN_CHARS, SELECT + 0x114B0  /* 256-colour characters of the course's picture */
    .set SELECT_THREE_SEVEN_SIZE, SELECT + 0x1A6B2  /* w: their bytes */
    .set SELECT_THREE_SEVEN_MAP, SELECT + 0x1A6B4  /* its cells */
    .set SELECT_NATIONAL_CHARS, SELECT + 0x1AC72  /* 256-colour characters of the course's picture */
    .set SELECT_NATIONAL_SIZE, SELECT + 0x213F6  /* w: their bytes */
    .set SELECT_NATIONAL_MAP, SELECT + 0x213F8  /* its cells */
    .set SELECT_DESERT_CHARS, SELECT + 0x2192A  /* 256-colour characters of the course's picture */
    .set SELECT_DESERT_SIZE, SELECT + 0x2786E  /* w: their bytes */
    .set SELECT_DESERT_MAP, SELECT + 0x27870  /* its cells */
    .set SELECT_COURSES_COLOURS, SELECT + 0x27ED0  /* 256 colours for the five */
    .set SELECT_NAMES_CHARS, SELECT + 0x280D0  /* characters of the course page's words */
    .set SELECT_NAMES_SIZE, SELECT + 0x2C750  /* l: their bytes */
    .set SELECT_COURSE_SELECT_MAP, SELECT + 0x2C754  /* 37 x 4 cells: COURSE SELECT */
    .set SELECT_SEA_SIDE_NAME_MAP, SELECT + 0x2C87C  /* 35 x 3: Sea-Side Street Galaxy */
    .set SELECT_DINOSAUR_NAME_MAP, SELECT + 0x2C94E  /* 27 x 3: Dinosaur Canyon */
    .set SELECT_THREE_SEVEN_NAME_MAP, SELECT + 0x2C9F0  /* 36 x 3: Three Seven Speedway */
    .set SELECT_NATIONAL_NAME_MAP, SELECT + 0x2CAC8  /* 37 x 3: National Park Speedway */
    .set SELECT_DESERT_NAME_MAP, SELECT + 0x2CBA6  /* 18 x 3: Desert City */
    .set SELECT_CARS_CHARS, SELECT + 0x2CC12  /* characters of the car page's words */
    .set SELECT_CARS_SIZE, SELECT + 0x34A14  /* l: their bytes */
    .set SELECT_CAR_SELECT_MAP, SELECT + 0x34A18  /* 31 x 4 cells: CAR SELECT */
    .set SELECT_BALANCE_NAME_MAP, SELECT + 0x34B10  /* 14 x 3: Balance */
    .set SELECT_GALLOP_NAME_MAP, SELECT + 0x34B64  /* 14 x 3: Gallop */
    .set SELECT_HORNET_NAME_MAP, SELECT + 0x34BB8  /* 14 x 3: Hornet */
    .set SELECT_MAGIC_NAME_MAP, SELECT + 0x34C0C  /* 14 x 3: Magic */
    .set SELECT_ORIOLE_NAME_MAP, SELECT + 0x34C60  /* 14 x 3: Oriole */
    .set SELECT_MAX_NAME_MAP, SELECT + 0x34CB4  /* 14 x 3: Max */
    .set SELECT_UMA_NAME_MAP, SELECT + 0x34D08  /* 14 x 3: Uma */
    .set SELECT_PHOENIX_NAME_MAP, SELECT + 0x34D5C  /* 14 x 3: Phoenix */
    .set SELECT_WOLF_NAME_MAP, SELECT + 0x34DB0  /* 14 x 3: Wolf */
    .set SELECT_CURSOR_1_MAP, SELECT + 0x34E04  /* 3 x 3: an arrow right, player 1's */
    .set SELECT_CURSOR_2_MAP, SELECT + 0x34E16  /* 3 x 3: an arrow left, player 2's */
    .set SELECT_AT_MAP, SELECT + 0x34E28  /* 5 x 3: AT */
    .set SELECT_MT_MAP, SELECT + 0x34E46  /* 5 x 3: MT */
    .set SELECT_DAYTONA_NAME_MAP, SELECT + 0x34E64  /* 14 x 3: Daytona */
    .set SELECT_UMA_2_NAME_MAP, SELECT + 0x34EB8  /* 11 x 3: Uma 2 */
    .set SELECT_MIRROR_MODE_MAP, SELECT + 0x34EFA  /* 24 x 5: MIRROR MODE */
    .set SELECT_ACCELERATION_MAP, SELECT + 0x34FEA  /* 32 x 3: ACCELERATION */
    .set SELECT_GRIP_MAP, SELECT + 0x350AA  /* 32 x 3: GRIP */
    .set SELECT_STAR_MAP, SELECT + 0x3516A  /* 3 x 3: a star */
    .set SELECT_MAX_SPEED_MAP, SELECT + 0x3517C  /* 32 x 3: MAX SPEED */
    .set SELECT_PLAYERS_MAP, SELECT + 0x3523C  /* 32 x 3: PLAYER 1, PLAYER 2 */
    .set SELECT_BEGINNER_MAP, SELECT + 0x352FC  /* 15 x 3: BEGINNER */
    .set SELECT_EXPERT_MAP, SELECT + 0x35356  /* EXPERT */
    .set SELECT_NORMAL_MAP, SELECT + 0x353B0  /* NORMAL */
    .set SELECT_SPECIAL_MAP, SELECT + 0x3540A  /* SPECIAL */
    .set SELECT_DIGITS_CHARS, SELECT + 0x35464  /* characters of the digits */
    .set SELECT_DIGITS_SIZE, SELECT + 0x35C04  /* l: their bytes */
    .set SELECT_SMALL_DIGITS_MAP, SELECT + 0x35C08  /* 3 x 2 cells a digit */
    .set SELECT_DIGITS_MAP, SELECT + 0x35C80  /* 3 x 3 cells a digit */
    .set SELECT_SLOW_CAR_BOOST_MAP, SELECT + 0x35D34  /* 37 x 4: SLOW CAR BOOST */
    .set SELECT_DELAY_TIME_MAP, SELECT + 0x35E5C  /* 29 x 4: DELAY TIME */
    .set SELECT_FREE_RUN_MAP, SELECT + 0x35F44  /* 15 x 3: Free run */
    .set SELECT_LAPS_MAP, SELECT + 0x35F9E  /* 9 x 3: Laps */
    .set SELECT_OFF_MAP, SELECT + 0x35FD4  /* 6 x 3: Off */
    .set SELECT_ON_MAP, SELECT + 0x35FF8  /* 6 x 3: On */
    .set SELECT_PLAYER_MAP, SELECT + 0x3601C  /* 12 x 3: Player */
    .set SELECT_SEC_MAP, SELECT + 0x36064  /* 7 x 3: sec */
    .set SELECT_SELECT_LAPS_MAP, SELECT + 0x3608E  /* 34 x 4: SELECT LAPS */
    .set SELECT_TIME_LAG_MAP, SELECT + 0x3619E  /* 23 x 4: TIME LAG */
    .set SELECT_TIME_LAG_ROW_MAP, SELECT + 0x36256  /* 16 x 3: Time lag */
    .set SELECT_ARROW_DOWN_MAP, SELECT + 0x362B6  /* 3 x 3 */
    .set SELECT_ARROW_UP_MAP, SELECT + 0x362C8  /* 3 x 3 */
    .set SELECT_TYPES_CHARS, SELECT + 0x362DA  /* characters of the words from SLOW CAR BOOST on */
    .set SELECT_TYPES_SIZE, SELECT + 0x3CDBC  /* l: their bytes */
    .set SELECT_COLOURS_0, SELECT + 0x3CDC0  /* 16 colours */
    .set SELECT_COLOURS_1, SELECT + 0x3CDE0  /* 16 colours */
    .set SELECT_COLOURS_2, SELECT + 0x3CE00  /* 16 colours */
    .set SELECT_COLOURS_3, SELECT + 0x3CE20  /* 16 colours */
    .set SELECT_COLOURS_4, SELECT + 0x3CE40  /* 16 colours */
    .set SELECT_COLOURS_5, SELECT + 0x3CE60  /* 16 colours */
    .set SELECT_COLOURS_6, SELECT + 0x3CE80  /* 16 colours */
    .set SELECT_COLOURS_6_LAST, SELECT + 0x3CE9C  /* its colour 14 */
    .set SELECT_COLOURS_7, SELECT + 0x3CEA0  /* 16 colours */
    .set SELECT_COLOURS_8, SELECT + 0x3CEC0  /* 16 colours */
    .set SELECT_COLOURS_8_LAST, SELECT + 0x3CEDC  /* its colour 14 */
    .set SELECT_COLOURS_9, SELECT + 0x3CEE0  /* 16 colours */
    .set SELECT_COLOURS_10, SELECT + 0x3CF00  /* 16 colours */
    .set SELECT_COLOURS_11, SELECT + 0x3CF20  /* 16 colours */
    .set SELECT_BALANCE_CHARS, SELECT + 0x3CF40  /* characters of the car's picture */
    .set SELECT_BALANCE_SIZE, SELECT + 0x41D80  /* l: their bytes */
    .set SELECT_BALANCE_MAP, SELECT + 0x41D84  /* 27 x 13 cells */
    .set SELECT_GALLOP_CHARS, SELECT + 0x42042  /* characters of the car's picture */
    .set SELECT_GALLOP_SIZE, SELECT + 0x46E44  /* l: their bytes */
    .set SELECT_GALLOP_MAP, SELECT + 0x46E48  /* 27 x 13 cells */
    .set SELECT_HORNET_CHARS, SELECT + 0x47106  /* characters of the car's picture */
    .set SELECT_HORNET_SIZE, SELECT + 0x4C088  /* l: their bytes */
    .set SELECT_HORNET_MAP, SELECT + 0x4C08C  /* 27 x 13 cells */
    .set SELECT_WOLF_CHARS, SELECT + 0x4C34A  /* characters of the car's picture */
    .set SELECT_WOLF_SIZE, SELECT + 0x512CC  /* l: their bytes */
    .set SELECT_WOLF_MAP, SELECT + 0x512D0  /* 27 x 13 cells */
    .set SELECT_MAX_CHARS, SELECT + 0x5158E  /* characters of the car's picture */
    .set SELECT_MAX_SIZE, SELECT + 0x563D0  /* l: their bytes */
    .set SELECT_MAX_MAP, SELECT + 0x563D4  /* 27 x 13 cells */
    .set SELECT_MAGIC_CHARS, SELECT + 0x56692  /* characters of the car's picture */
    .set SELECT_MAGIC_SIZE, SELECT + 0x5B414  /* l: their bytes */
    .set SELECT_MAGIC_MAP, SELECT + 0x5B418  /* 27 x 13 cells */
    .set SELECT_ORIOLE_CHARS, SELECT + 0x5B6D6  /* characters of the car's picture */
    .set SELECT_ORIOLE_SIZE, SELECT + 0x605D8  /* l: their bytes */
    .set SELECT_ORIOLE_MAP, SELECT + 0x605DC  /* 27 x 13 cells */
    .set SELECT_PHOENIX_CHARS, SELECT + 0x6089A  /* characters of the car's picture */
    .set SELECT_PHOENIX_SIZE, SELECT + 0x64F5C  /* l: their bytes */
    .set SELECT_PHOENIX_MAP, SELECT + 0x64F60  /* 27 x 13 cells */
    .set SELECT_OUR_CODE, SELECT + 0x6A000  /* tools/car_pictures.py's, over the picture of the Daytona: it draws the cars' pictures */
    .set SELECT_OUR_CODE_GEARBOXES, SELECT + 0x6A004  /* its second way in */
    .set SELECT_OUR_CODE_3, SELECT + 0x6A008  /* its third */
    .set SELECT_OUR_CODE_4, SELECT + 0x6A00C  /* its fourth */
    .set SELECT_HORSE_1_CHARS, SELECT + 0x6AA62  /* characters of the car's picture */
    .set SELECT_HORSE_1_SIZE, SELECT + 0x6E0A4  /* l: their bytes */
    .set SELECT_HORSE_1_MAP, SELECT + 0x6E0A8  /* 27 x 13 cells */
    .set SELECT_HORSE_2_CHARS, SELECT + 0x6E366  /* characters of the car's picture */
    .set SELECT_HORSE_2_SIZE, SELECT + 0x71928  /* l: their bytes */
    .set SELECT_HORSE_2_MAP, SELECT + 0x7192C  /* 27 x 13 cells */
    .set SELECT_ARCADE_COLOURS, SELECT + 0x71BEA  /* 256 colours of the course page, for that mode */
    .set SELECT_TIME_ATTACK_COLOURS, SELECT + 0x71DEA  /* 256 colours of the course page, for that mode */
    .set SELECT_TWO_PLAYER_COLOURS, SELECT + 0x71FEA  /* 256 colours of the course page, for that mode */
    .set SELECT_LINK_COLOURS, SELECT + 0x721EA  /* 256 colours of the course page, for that mode */
    .set SELECT_MODEM_COLOURS, SELECT + 0x723EA  /* 256 colours of the course page, for that mode */

/* Behind that each has its own background: the size of its characters, its map and its colours. The first three. */
    .set ARC_BACK_SIZE, SELECT + 0x86EAC  /* l: the bytes at SELECT_BACK_CHARS */
    .set ARC_BACK_MAP, SELECT + 0x86EB0  /* 88 x 56 cells */
    .set ARC_BACK_COLOURS, SELECT + 0x89530  /* 256 colours */
    .set TWO_P_BACK_SIZE, SELECT + 0x8726C  /* l: the bytes at SELECT_BACK_CHARS */
    .set TWO_P_BACK_MAP, SELECT + 0x87270  /* 88 x 56 cells */
    .set TWO_P_BACK_COLOURS, SELECT + 0x898F0  /* 256 colours */
    .set TA_BACK_SIZE, SELECT + 0x8B2AC  /* l: the bytes at SELECT_BACK_CHARS */
    .set TA_BACK_MAP, SELECT + 0x8B2B0  /* 88 x 56 cells */
    .set TA_BACK_COLOURS, SELECT + 0x8D930  /* 256 colours */
    .set SELECT_BACK_CHARS, SELECT + 0x725EC  /* the background's characters in those three. In LINK.DAT and XBANDISE.DAT the other console's cursors and gearboxes */

/* LINK.DAT and XBANDISE.DAT. */
    .set LINKED_CHARS_SIZE, SELECT + 0x7302C  /* l: the bytes at SELECT_BACK_CHARS */
    .set LINKED_CURSOR_1_MAP, SELECT + 0x73030  /* 3 x 3 cells: an arrow right */
    .set LINKED_CURSOR_2_MAP, SELECT + 0x73042  /* an arrow left */
    .set LINKED_PANEL_MAP, SELECT + 0x73054  /* 27 x 13: a shade over the other console's half */
    .set LINKED_AT_MAP, SELECT + 0x73312  /* 5 x 3: AT */
    .set LINKED_MT_MAP, SELECT + 0x73330  /* 5 x 3: MT */
    .set LINKED_MORE_CHARS, SELECT + 0x73370  /* in LINK.DAT the waiting picture's characters, in XBANDISE.DAT the countdown's */

/* LINK.DAT alone. */
    .set LINK_WAIT_SIZE, SELECT + 0x87DB0  /* l: the bytes at LINKED_MORE_CHARS */
    .set LINK_WAIT_MAP, SELECT + 0x87DB4  /* 88 x 56 cells */
    .set LINK_WAIT_COLOURS, SELECT + 0x8A434  /* 256 colours */
    .set LINK_CABLE_CHARS, SELECT + 0x8A634  /* characters of the cable */
    .set LINK_CABLE_SIZE, SELECT + 0x8B594  /* l: their bytes */
    .set LINK_CABLE_1_MAP, SELECT + 0x8B598  /* 24 x 8: the cable from one console */
    .set LINK_CABLE_2_MAP, SELECT + 0x8B718  /* 25 x 9: from the other */
    .set LINK_CABLE_COLOURS_1, SELECT + 0x8B8DA  /* 16 colours; they run along the cable */
    .set LINK_CABLE_COLOURS_2, SELECT + 0x8B8FA  /* 16 colours */
    .set LINK_CABLE_COLOURS_2_4, SELECT + 0x8B900  /* its colour 3 */
    .set LINK_DIGITS_CHARS, SELECT + 0x8B91A  /* characters of the seconds */
    .set LINK_DIGITS_SIZE, SELECT + 0x8DD1C  /* l: their bytes */
    .set LINK_DIGITS_MAP, SELECT + 0x8DD20  /* 7 x 5 cells a digit */
    .set LINK_DIGITS_COLOURS, SELECT + 0x8DFDC  /* 16 colours */
    .set LINK_PLAYERS_CHARS, SELECT + 0x8DFFC  /* characters of Player 1 and 2 */
    .set LINK_PLAYERS_SIZE, SELECT + 0x8E63C  /* l: their bytes */
    .set LINK_PLAYER_1_MAP, SELECT + 0x8E640  /* 14 x 3: Player 1 */
    .set LINK_PLAYER_2_MAP, SELECT + 0x8E694  /* Player 2 */
    .set LINK_PLAYERS_COLOURS, SELECT + 0x8E6E8  /* 16 colours */
    .set LINK_BACK_CHARS, SELECT + 0x8E708  /* the select screens' background */
    .set LINK_BACK_SIZE, SELECT + 0xA1808  /* l: its characters' bytes */
    .set LINK_BACK_MAP, SELECT + 0xA180C  /* 88 x 56 cells */
    .set LINK_BACK_COLOURS, SELECT + 0xA3E8C  /* 256 colours */

/* XBANDISE.DAT alone: play by modem. */
    .set XBAND_COUNTDOWN_SIZE, SELECT + 0x75390  /* l: the bytes at LINKED_MORE_CHARS */
    .set XBAND_COUNTDOWN_DIGITS_MAP, SELECT + 0x75394  /* 7 x 4 cells a digit */
    .set XBAND_BRACKET_LEFT_MAP, SELECT + 0x755C4  /* 3 x 7: a bracket */
    .set XBAND_BRACKET_RIGHT_MAP, SELECT + 0x755EE  /* the other */
    .set XBAND_COUNTDOWN_COLOURS, SELECT + 0x75618  /* 16 colours */
    .set XBAND_BOOST_NOTE_CHARS, SELECT + 0x75638  /* characters of a note */
    .set XBAND_BOOST_NOTE_SIZE, SELECT + 0x77738  /* l: their bytes */
    .set XBAND_BOOST_NOTE_MAP, SELECT + 0x7773C  /* 38 x 8: in Japanese, SLOW CAR BOOST is off only when both players choose off */
    .set XBAND_BOOST_NOTE_COLOURS, SELECT + 0x7799C  /* 16 colours */
    .set XBAND_HAND_CHARS, SELECT + 0x779BC  /* characters of a pointing hand */
    .set XBAND_HAND_SIZE, SELECT + 0x77C7C  /* l: their bytes */
    .set XBAND_HAND_MAP, SELECT + 0x77C80  /* 6 x 4 */
    .set XBAND_HAND_COLOURS, SELECT + 0x77CB0  /* 16 colours */
    .set XBAND_DOOR_CHARS, SELECT + 0x77CD0  /* link error 1: the CD door was opened */
    .set XBAND_DOOR_SIZE, SELECT + 0x79530  /* l: its characters' bytes */
    .set XBAND_DOOR_MAP, SELECT + 0x79534  /* 44 x 28 */
    .set XBAND_RESET_CHARS, SELECT + 0x79ED4  /* link error 2: reset was pressed */
    .set XBAND_RESET_SIZE, SELECT + 0x7B8F4  /* l */
    .set XBAND_RESET_MAP, SELECT + 0x7B8F8  /* 44 x 28 */
    .set XBAND_LINE_CHARS, SELECT + 0x7C298  /* link error 3: trouble on the line */
    .set XBAND_LINE_SIZE, SELECT + 0x7D2F8  /* l */
    .set XBAND_LINE_MAP, SELECT + 0x7D2FC  /* 44 x 28 */
    .set XBAND_ERROR_COLOURS, SELECT + 0x7DC9C  /* 16 colours for the three */
    .set XBAND_BACK_CHARS, SELECT + 0x7DCBC  /* the select screens' background */
    .set XBAND_BACK_SIZE, SELECT + 0x909FC  /* l: its characters' bytes */
    .set XBAND_BACK_MAP, SELECT + 0x90A00  /* 88 x 56 cells */
    .set XBAND_BACK_COLOURS, SELECT + 0x93080  /* 256 colours */

/* STARTn.BIN: the picture of course n before its race. */
    .set START_PICTURE, LOAD_PLACE
    .set START4_SIZE, START_PICTURE + 0x11E00  /* l: the bytes of its characters, which begin the file */
    .set START4_MAP, START_PICTURE + 0x11E04  /* 44 x 28 cells */
    .set START4_COLOURS, START_PICTURE + 0x127A4  /* 256 colours */
    .set START0_SIZE, START_PICTURE + 0x12B00  /* l: the bytes of its characters, which begin the file */
    .set START0_MAP, START_PICTURE + 0x12B04  /* 44 x 28 cells */
    .set START0_COLOURS, START_PICTURE + 0x134A4  /* 256 colours */
    .set START3_SIZE, START_PICTURE + 0x12E80  /* l: the bytes of its characters, which begin the file */
    .set START3_MAP, START_PICTURE + 0x12E84  /* 44 x 28 cells */
    .set START3_COLOURS, START_PICTURE + 0x13824  /* 256 colours */
    .set START2_SIZE, START_PICTURE + 0x13380  /* l: the bytes of its characters, which begin the file */
    .set START2_MAP, START_PICTURE + 0x13384  /* 44 x 28 cells */
    .set START2_COLOURS, START_PICTURE + 0x13D24  /* 256 colours */
    .set START1_SIZE, START_PICTURE + 0x133C0  /* l: the bytes of its characters, which begin the file */
    .set START1_MAP, START_PICTURE + 0x133C4  /* 44 x 28 cells */
    .set START1_COLOURS, START_PICTURE + 0x13D64  /* 256 colours */
