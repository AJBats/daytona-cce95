/* The name entry program's places in memory, besides its variables and those of src/memory.s: the parts of the picture files it reads.
 * The files hold a size behind the characters it counts, then the map, then the colours; w a cell and a colour. What each one shows was seen by drawing it. */

/* NAMED.BIN: the name entry. */
    .set NAMED, LOAD_PLACE
    .set NAMED_DAYTONA_SIZE, NAMED + 0x05E80  /* l: their bytes */
    .set NAMED_DAYTONA_MAP, NAMED + 0x05E84  /* 32 x 12 cells */
    .set NAMED_BALANCE_CHARS, NAMED + 0x06184  /* 256-colour characters of the car's picture */
    .set NAMED_BALANCE_SIZE, NAMED + 0x0BC84  /* l: their bytes */
    .set NAMED_BALANCE_MAP, NAMED + 0x0BC88  /* 32 x 12 cells */
    .set NAMED_GALLOP_CHARS, NAMED + 0x0BF88  /* 256-colour characters of the car's picture */
    .set NAMED_GALLOP_SIZE, NAMED + 0x11A48  /* l: their bytes */
    .set NAMED_GALLOP_MAP, NAMED + 0x11A4C  /* 32 x 12 cells */
    .set NAMED_HORNET_CHARS, NAMED + 0x11D4C  /* 256-colour characters of the car's picture */
    .set NAMED_HORNET_SIZE, NAMED + 0x1790C  /* l: their bytes */
    .set NAMED_HORNET_MAP, NAMED + 0x17910  /* 32 x 12 cells */
    .set NAMED_WOLF_CHARS, NAMED + 0x17C10  /* 256-colour characters of the car's picture */
    .set NAMED_WOLF_SIZE, NAMED + 0x1D790  /* l: their bytes */
    .set NAMED_WOLF_MAP, NAMED + 0x1D794  /* 32 x 12 cells */
    .set NAMED_MAX_CHARS, NAMED + 0x1DA94  /* 256-colour characters of the car's picture */
    .set NAMED_MAX_SIZE, NAMED + 0x234D4  /* l: their bytes */
    .set NAMED_MAX_MAP, NAMED + 0x234D8  /* 32 x 12 cells */
    .set NAMED_MAGIC_CHARS, NAMED + 0x237D8  /* 256-colour characters of the car's picture */
    .set NAMED_MAGIC_SIZE, NAMED + 0x29358  /* l: their bytes */
    .set NAMED_MAGIC_MAP, NAMED + 0x2935C  /* 32 x 12 cells */
    .set NAMED_ORIOLE_CHARS, NAMED + 0x2965C  /* 256-colour characters of the car's picture */
    .set NAMED_ORIOLE_SIZE, NAMED + 0x2F21C  /* l: their bytes */
    .set NAMED_ORIOLE_MAP, NAMED + 0x2F220  /* 32 x 12 cells */
    .set NAMED_PHOENIX_CHARS, NAMED + 0x2F520  /* 256-colour characters of the car's picture */
    .set NAMED_PHOENIX_SIZE, NAMED + 0x34760  /* l: their bytes */
    .set NAMED_PHOENIX_MAP, NAMED + 0x34764  /* 32 x 12 cells */
    .set NAMED_HORSE_1_CHARS, NAMED + 0x34A64  /* 256-colour characters of the car's picture */
    .set NAMED_HORSE_1_SIZE, NAMED + 0x39EE4  /* l: their bytes */
    .set NAMED_HORSE_1_MAP, NAMED + 0x39EE8  /* 32 x 12 cells */
    .set NAMED_HORSE_2_CHARS, NAMED + 0x3A228  /* 256-colour characters of the car's picture */
    .set NAMED_HORSE_2_SIZE, NAMED + 0x3F2E8  /* l: their bytes */
    .set NAMED_HORSE_2_MAP, NAMED + 0x3F2EC  /* 32 x 12 cells */
    .set NAMED_CARS_COLOURS, NAMED + 0x3F5EC  /* 256 colours for the eleven */
    .set NAMED_CHARS, NAMED + 0x3F7EC  /* characters of the letters and words */
    .set NAMED_CHARS_SIZE, NAMED + 0x4956C  /* l: their bytes */
    .set NAMED_LETTERS_MAP, NAMED + 0x49570  /* 3 x 2 cells a letter */
    .set NAMED_ST_MAP, NAMED + 0x49750  /* 3 x 3: st */
    .set NAMED_ND_MAP, NAMED + 0x49762  /* nd */
    .set NAMED_RD_MAP, NAMED + 0x49774  /* rd */
    .set NAMED_TH_MAP, NAMED + 0x49786  /* th */
    .set NAMED_THREE_SEVEN_MAP, NAMED + 0x49798  /* 64 x 3 cells: Three Seven Speedway */
    .set NAMED_DINOSAUR_MAP, NAMED + 0x49918  /* Dinosaur Canyon */
    .set NAMED_SEA_SIDE_MAP, NAMED + 0x49A98  /* Sea-Side Street Galaxy */
    .set NAMED_NATIONAL_MAP, NAMED + 0x49C18  /* National Park Speedway */
    .set NAMED_DESERT_MAP, NAMED + 0x49D98  /* Desert City */
    .set NAMED_TOTAL_TIME_MAP, NAMED + 0x49F18  /* 13 x 3: Total time */
    .set NAMED_LAP_TIME_MAP, NAMED + 0x49F66  /* 12 x 3: Lap time */
    .set NAMED_FASTEST_LAP_MAP, NAMED + 0x49FAE  /* 14 x 3: Fastest lap */
    .set NAMED_COURSE_RECORD_MAP, NAMED + 0x4A002  /* 19 x 3: Course Record */
    .set NAMED_BEST_LAP_MAP, NAMED + 0x4A074  /* 11 x 3: Best lap */
    .set NAMED_SECTION_LAP_MAP, NAMED + 0x4A0B6  /* 14 x 3: Section lap */
    .set NAMED_REPLAY_MAP, NAMED + 0x4A10A  /* 14 x 3: REPLAY? */
    .set NAMED_YES_MAP, NAMED + 0x4A15E  /* 8 x 3: YES */
    .set NAMED_NO_MAP, NAMED + 0x4A18E  /* 8 x 3: NO */
    .set NAMED_AT_MAP, NAMED + 0x4A1BE  /* 4 x 3: AT */
    .set NAMED_MT_MAP, NAMED + 0x4A1D6  /* MT */
    .set NAMED_R_MAP, NAMED + 0x4A1EE  /* 3 x 3: R */
    .set NAMED_BALANCE_SMALL_MAP, NAMED + 0x4A200  /* 5 x 3 cells: its small picture */
    .set NAMED_HORNET_SMALL_MAP, NAMED + 0x4A21E  /* 5 x 3 cells: its small picture */
    .set NAMED_ORIOLE_SMALL_MAP, NAMED + 0x4A23C  /* 5 x 3 cells: its small picture */
    .set NAMED_HORSE_2_SMALL_MAP, NAMED + 0x4A25A  /* 5 x 3 cells: its small picture */
    .set NAMED_GALLOP_SMALL_MAP, NAMED + 0x4A278  /* 5 x 3 cells: its small picture */
    .set NAMED_MAGIC_SMALL_MAP, NAMED + 0x4A296  /* 5 x 3 cells: its small picture */
    .set NAMED_PHOENIX_SMALL_MAP, NAMED + 0x4A2B4  /* 5 x 3 cells: its small picture */
    .set NAMED_WOLF_SMALL_MAP, NAMED + 0x4A2D2  /* 5 x 3 cells: its small picture */
    .set NAMED_DAYTONA_SMALL_MAP, NAMED + 0x4A2F0  /* 5 x 3 cells: its small picture */
    .set NAMED_MAX_SMALL_MAP, NAMED + 0x4A30E  /* 5 x 3 cells: its small picture */
    .set NAMED_HORSE_1_SMALL_MAP, NAMED + 0x4A32C  /* 5 x 3 cells: its small picture */
    .set NAMED_COLOURS_0, NAMED + 0x4A34A  /* 16 colours */
    .set NAMED_COLOURS_1, NAMED + 0x4A36A  /* 16 colours */
    .set NAMED_COLOURS_2, NAMED + 0x4A38A  /* 16 colours */
    .set NAMED_COLOURS_3, NAMED + 0x4A3AA  /* 16 colours */
    .set NAMED_COLOURS_4, NAMED + 0x4A3CA  /* 16 colours */
    .set NAMED_COLOURS_5, NAMED + 0x4A3EA  /* 16 colours */
    .set NAMED_COLOURS_6, NAMED + 0x4A40A  /* 16 colours */
    .set NAMED_COLOURS_7, NAMED + 0x4A42A  /* 16 colours */
    .set NAMED_COLOURS_8, NAMED + 0x4A44A  /* 16 colours */
    .set NAMED_COLOURS_9, NAMED + 0x4A46A  /* 16 colours */
    .set NAMED_COLOURS_10, NAMED + 0x4A48A  /* 16 colours */
    .set NAMED_BACK_CHARS, NAMED + 0x4A4AC  /* the background's characters */
    .set NAMED_BACK_SIZE, NAMED + 0x55EEC  /* l: their bytes */
    .set NAMED_BACK_MAP, NAMED + 0x55EF0  /* 88 x 56 cells */
    .set NAMED_BACK_COLOURS, NAMED + 0x58570  /* 256 colours */
    .set NAMED_OUR_CODE, NAMED + 0x58780  /* tools/name_pictures.py's, added behind the file */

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
