/* signed_square: CCE's 4BCC-4BEB
 * The square of a number with a sign, minus for one below 0. */
    .global signed_square
signed_square:
    move.b d0, d0
    bmi.s .L_4BDC
    andi.w #0x7f, d0
.L_4BD4:
    add.w d0, d0
    move.w square_table(pc,d0.w), d0
    rts
.L_4BDC:
    neg.b d0
    andi.w #0x7f, d0
    add.w d0, d0
    move.w square_table(pc,d0.w), d0
    neg.w d0
    rts
