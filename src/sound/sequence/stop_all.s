/* stop_all: CCE's 5286-52B5
 * Stops all sequences. */
    .global stop_all
stop_all:
    bsr.w sequence_memory
    move.w #0x7, d6
.L_528E:
    move.b #0x0, (a6)
    move.b #0x1, d7
    bsr.w end_notes
    move.b #0x0, 0x2(a6)
    move.b #0x0, 0x3(a6)
    bsr.w report_state
    adda.l #0x60, a6
    dbra d6, .L_528E
    rts
