/* smooth: CCE's 5B74-5B8F
 * The mean of a value from the chip and the last one. */
    .global smooth
smooth:
    movem.l d1, -(a7)
    move.w (a0), d0
    tst.w d0
    bpl.w .L_5B82
    neg.w d0
.L_5B82:
    move.w (a1), d1
    add.w d1, d0
    lsr.w #0x1, d0
    move.w d0, (a1)
    movem.l (a7)+, d1
    rts
