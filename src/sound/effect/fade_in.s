/* fade_in: CCE's 5900-5925
 * The master volume back up in steps. */
    .global fade_in
fade_in:
    movem.l d0-d7/a0-a6, -(a7)
    move.w 0x7f6.w, d7
    movea.l #0x100401, a0
    moveq #1, d1
.L_5910:
    move.b d1, (a0)
    moveq #127, d6
.L_5914:
    dbra d6, .L_5914
    cmp.w d1, d7
    beq.s .L_5920
    addq.w #0x1, d1
    bra.s .L_5910
.L_5920:
    movem.l (a7)+, d0-d7/a0-a6
    rts
