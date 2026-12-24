/* Names for the ending program's variables outside it. */
    .set roll_y, program_ram  /* How far the first layer has gone up, in lines. */
    .set roll_y_2, program_ram + 0x4  /* The same for the second layer. */
    .set fade_state, program_ram + 0x8  /* 0 still, 1 in, 3 out. */
    .set fade_level, program_ram + 0xA  /* The colour offset fade_step writes, -FFh to 0. */
    .set fade_speed, program_ram + 0xC  /* What a step of the fade is, always 4. */
