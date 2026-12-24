/* square: CCE's 4BC6-4BCB
 * The square of d0 (0-255), from square_table. */
    .global square
square:
    andi.w #0xff, d0
    bra.s .L_4BD4
