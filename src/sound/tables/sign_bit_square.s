/* sign_bit_square: CCE's 4BEC-4C09
 * The square of seven bits, minus if bit 7 is set. */
    .global sign_bit_square
sign_bit_square:
    move.b d0, d0
    bpl.s .L_4BFE
    andi.w #0x7f, d0
    add.w d0, d0
    move.w square_table(pc,d0.w), d0
    neg.w d0
    rts
.L_4BFE:
    andi.w #0x7f, d0
    add.w d0, d0
    move.w square_table(pc,d0.w), d0
    rts
