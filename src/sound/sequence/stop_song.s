/* stop_song: CCE's 5480-549F
 * Stops a sequence and ends its notes. */
    .global stop_song
stop_song:
    move.b #0x0, (a6)
    move.b #0x1, d7
    bsr.w end_notes
    move.b #0x0, 0x2(a6)
    move.b #0x0, 0x3(a6)
    bsr.w report_state
    or.w d0, d0
    rts
