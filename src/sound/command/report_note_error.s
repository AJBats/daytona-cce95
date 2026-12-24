/* report_note_error: CCE's 5AA0-5AB7
 * Writes error d0 to 0x781 for the sequence at work. */
    .global report_note_error
report_note_error:
    movem.l d1/a0, -(a7)
    moveq #0, d1
    move.b 0x1800(a6), d1
    movea.w #0x781, a0
    move.b d0, (a0,d1.w)
    movem.l (a7)+, d1/a0
    rts
