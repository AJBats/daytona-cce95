/* report_error: CCE's 5A82-5A9F
 * Writes a sequence's error to 0x781. */
    .global report_error
report_error:
    movem.l d0/d2/a0, -(a7)
    movea.w #0x781, a0
    move.b 0x3(a6), d0
    moveq #0, d2
    move.b 0x1(a6), d2
    add.w d2, d2
    move.b d0, (a0,d2.w)
    movem.l (a7)+, d0/d2/a0
    rts
