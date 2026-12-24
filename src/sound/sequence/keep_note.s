/* keep_note: CCE's 5AB8-5B01
 * Notes a key that has to end after d4, in the 32 places at 0x9C00. */
    .global keep_note
keep_note:
    movem.l d7/a5, -(a7)
    moveq #32, d7
    move.w #0x2700, sr
    move.w sr, -(a7)
.L_5AC4:
    btst #0x7, (a5)
    beq.w .L_5AE2
    adda.l #0xc, a5
    subq.b #0x1, d7
    bne.s .L_5AC4
    ori.b #0x1, ccr
.L_5ADA:
    move.w (a7)+, sr
    movem.l (a7)+, d7/a5
    rts
.L_5AE2:
    move.b d0, 0x1(a5)
    move.b d1, 0x2(a5)
    move.b d2, 0x3(a5)
    move.b d3, 0x0(a5)
    move.l d4, 0x4(a5)
    move.l a6, 0x8(a5)
    bset #0x7, (a5)
    or.w d0, d0
    bra.s .L_5ADA
