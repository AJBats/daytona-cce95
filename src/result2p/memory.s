/* The two-player results program's places in memory, besides its variables and those of src/memory.s. */
/* Behind the program: where its copy of Sega's 3D library has its variables. Only code that nothing calls uses them. */
    .set LIB_MATRICES, 0x0609A2B8
    .set LIB_MATRICES_SLAVE, 0x0609A678
    .set LIB_COMMAND_LAST, 0x0609A6B8  /* l, and l + 4 */
    .set LIB_TWO_VIEWS, 0x0609A6C0  /* b */
    .set LIB_MODEL_SPACE, 0x0609A6C4  /* l */
    .set LIB_TEXTURE_SPACE, 0x0609A6C8  /* l */
/* Our code and tables, added at the end of the file by tools/name_pictures.py: the pictures of cars on DUSA's bodies. */
    .set OUR_PICTURES_CODE, 0x0609B000
    .set OUR_CAR_PICTURES, OUR_PICTURES_CODE + 0x200  /* 16 bytes a car: characters, map, w columns and rows, l bytes */
    .set OUR_CAR_1, OUR_PICTURES_CODE + 0x2D0  /* b: which of them player 1's car is */
    .set OUR_CAR_2, OUR_CAR_1 + 1

/* The VDP2's memory: four layers of two pages of 64 x 64 cells, wider than this program needs. */
    .set PAGES_NBG1, VDP2_VRAM + 0x20000
    .set PAGES_NBG2, VDP2_VRAM + 0x24000
    .set PAGES_NBG3, VDP2_VRAM + 0x40000  /* the cars */
    .set PAGES_NBG0, VDP2_VRAM + 0x44000
    .set BLANK_CELL, VDP2_VRAM + 0x01DE0  /* character EFh, kept empty */
