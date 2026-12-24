/* report_state: CCE's 5A64-5A81
 * Writes a sequence's state to 0x780. */
    .global report_state
report_state:
    movem.l d0/d2/a0, -(a7)
    movea.w #0x780, a0
    move.b 0x2(a6), d0
    moveq #0, d2
    move.b 0x1(a6), d2
    add.w d2, d2
    move.b d0, (a0,d2.w)
    movem.l (a7)+, d0/d2/a0
    rts
