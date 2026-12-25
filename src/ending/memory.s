/* The ending program's places in memory, besides its variables and those of src/memory.s. */
    .set ROLL_MAP, LOAD_PLACE  /* once END_DATA.BIN is handed out: the staff roll's map, 128 cells (100h bytes) a row. put_piece fills it */
    .set ROLL_MAP_RIGHT, ROLL_MAP + 0x80  /* its right half */
