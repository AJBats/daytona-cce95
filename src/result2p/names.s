/* Names for the result2p program's variables outside it. */
    .set lap_times, program_end  /* Both players' lap times, 15 longs each. */
    .set laps_scroll, program_end + 0x78  /* Where the laps' layer is scrolled to: across, down. */
    .set result_answer, program_end + 0x88  /* What result_frame returns. */
    .set at_rest, program_end + 0x89  /* 1: the laps don't scroll, so the next up or down makes a sound. */
    .set time_left, program_end + 0x8A  /* Ticks left to press a button, over the modem. */
    .set countdown_column, program_end + 0x8C  /* Where the countdown is drawn: column, then row (06099EAD). */
    .set link_lost, program_end + 0x8E  /* 1 once a link error has come. */
    .set link_lost_ticks, program_end + 0x90  /* Ticks since then. */
