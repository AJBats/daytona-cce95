/* The backup program's places in memory, besides its variables and those of src/memory.s: the parts of the picture files it reads.
 * The files hold a size behind the characters it counts, then the map, then the colours; w a cell and a colour. What each one shows was seen by drawing it. */

/* MES_BG.DAT: the messages' background. */
    .set MES_BG, LOAD_PLACE
    .set MES_BG_SIZE, MES_BG + 0x00C80  /* l: the bytes of its characters, which begin the file */
    .set MES_BG_YES_MAP, MES_BG + 0x00C84  /* one answer, 7 x 3 cells */
    .set MES_BG_NO_MAP, MES_BG + 0x00CAE  /* the other */
    .set MES_BG_COLOURS_1, MES_BG + 0x016EA  /* 256 colours */
    .set MES_BG_COLOURS_2, MES_BG + 0x018EA  /* 256 colours */

/* MESn.DAT at 00240000: message n. The size of its characters (l), which begin the file, then its map. */
    .set MES, 0x00240000
    .set MES3_SIZE, MES + 0x02740  /* l */
    .set MES3_MAP, MES + 0x02744
    .set MES6_SIZE, MES + 0x02E40  /* l */
    .set MES6_MAP, MES + 0x02E44
    .set MES8_SIZE, MES + 0x039C0  /* l */
    .set MES8_MAP, MES + 0x039C4
    .set MES4_SIZE, MES + 0x03D00  /* l */
    .set MES4_MAP, MES + 0x03D04
    .set MES7_SIZE, MES + 0x04200  /* l */
    .set MES7_MAP, MES + 0x04204
    .set MES16_SIZE, MES + 0x04340  /* l */
    .set MES16_MAP, MES + 0x04344
    .set MES2_SIZE, MES + 0x04BC0  /* l */
    .set MES2_MAP, MES + 0x04BC4
    .set MES17_SIZE, MES + 0x05480  /* l */
    .set MES17_MAP, MES + 0x05484
    .set MES9_SIZE, MES + 0x05A40  /* l */
    .set MES9_MAP, MES + 0x05A44
    .set MES14_SIZE, MES + 0x05C80  /* l */
    .set MES14_MAP, MES + 0x05C84
    .set MES18_SIZE, MES + 0x06040  /* l */
    .set MES18_MAP, MES + 0x06044
    .set MES5_SIZE, MES + 0x07840  /* l */
    .set MES5_MAP, MES + 0x07844
    .set MES1_SIZE, MES + 0x07DC0  /* l */
    .set MES1_MAP, MES + 0x07DC4
    .set MES19_SIZE, MES + 0x08300  /* l */
    .set MES19_MAP, MES + 0x08304
    .set MES11_SIZE, MES + 0x08980  /* l */
    .set MES11_MAP, MES + 0x08984
    .set MES12_SIZE, MES + 0x08A40  /* l */
    .set MES12_MAP, MES + 0x08A44
    .set MES20_SIZE, MES + 0x0A2C0  /* l */
    .set MES20_MAP, MES + 0x0A2C4
    .set MES15_SIZE, MES + 0x0D9C0  /* l */
    .set MES15_MAP, MES + 0x0D9C4
    .set MES10_SIZE, MES + 0x0DA40  /* l */
    .set MES10_MAP, MES + 0x0DA44
    .set MES13_SIZE, MES + 0x11A00  /* l */
    .set MES13_MAP, MES + 0x11A04

/* LOGO.DAT, and LOGO2.DAT when the modem is on: what is shown before the title. */
    .set LOGO, LOAD_PLACE
    .set LOGO_NOTICE_SIZE, LOGO + 0x0F200  /* l: the bytes of the notice's characters, which begin the file */
    .set LOGO_NOTICE_MAP, LOGO + 0x0F204  /* 88 x 56 cells */
    .set LOGO_NOTICE_COLOURS, LOGO + 0x11884  /* 256 colours */
    .set LOGO_SECOND_CHARS, LOGO + 0x11A84  /* the second picture's characters */
    .set LOGO_SECOND_SIZE, LOGO + 0x18844  /* l, in LOGO.DAT */
    .set LOGO_SECOND_MAP, LOGO + 0x18848  /* 88 x 56 cells */
    .set LOGO_SECOND_COLOURS, LOGO + 0x1AEC8  /* 256 colours */
    .set LOGO_THIRD_CHARS, LOGO + 0x1B0C8  /* the third picture's characters, in LOGO.DAT */
    .set LOGO_THIRD_SIZE, LOGO + 0x2CD88  /* l */
    .set LOGO_THIRD_MAP, LOGO + 0x2CD8C  /* 88 x 56 cells */
    .set LOGO_THIRD_COLOURS, LOGO + 0x2F40C  /* 256 colours */
    .set LOGO2_SECOND_SIZE, LOGO + 0x29BC4  /* l, in LOGO2.DAT */
    .set LOGO2_SECOND_MAP, LOGO + 0x29BC8  /* 88 x 56 cells */
    .set LOGO2_SECOND_COLOURS, LOGO + 0x2C248  /* 256 colours */
    .set LOGO2_ERROR_1_CHARS, LOGO + 0x2C448  /* link error 1 */
    .set LOGO2_ERROR_1_SIZE, LOGO + 0x2DCA8  /* l */
    .set LOGO2_ERROR_1_MAP, LOGO + 0x2DCAC  /* 44 x 28 cells */
    .set LOGO2_ERROR_2_CHARS, LOGO + 0x2E64C  /* link error 2 */
    .set LOGO2_ERROR_2_SIZE, LOGO + 0x3006C  /* l */
    .set LOGO2_ERROR_2_MAP, LOGO + 0x30070  /* 44 x 28 */
    .set LOGO2_ERROR_3_CHARS, LOGO + 0x30A10  /* link error 3 */
    .set LOGO2_ERROR_3_SIZE, LOGO + 0x31A70  /* l */
    .set LOGO2_ERROR_3_MAP, LOGO + 0x31A74  /* 44 x 28 */
    .set LOGO2_ERROR_COLOURS, LOGO + 0x32414  /* 16 colours */

/* STARTn.BIN: the picture of course n before its race. Only unused code asks for it. */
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
