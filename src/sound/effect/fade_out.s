/* fade_out: CCE's 5846-587F
 * The master volume down in steps. */
    .global fade_out
fade_out:
    movem.l d0-d7/a0-a6, -(a7)
    movea.l #0x100401, a0
    move.w 0x7f6.w, d1
    beq.s .L_5864
.L_5856:
    move.b d1, (a0)
    subq.b #0x1, d1
    moveq #127, d6
.L_585C:
    dbra d6, .L_585C
    tst.w d1
    bne.s .L_5856
.L_5864:
    movea.l #0x100000, a0
    moveq #31, d7
.L_586C:
    ori.b #0x1f, 0xb(a0)
    adda.w #0x20, a0
    dbra d7, .L_586C
    movem.l (a7)+, d0-d7/a0-a6
    rts
