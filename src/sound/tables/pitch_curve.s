/* pitch_curve: CCE's 4E0A-4E21
 * The pitch for d0, a number with a sign. */
    .global pitch_curve
pitch_curve:
    andi.w #0xff, d0
    add.b d0, d0
    bcs.s .L_4E18
    move.w pitch_curve_table(pc,d0.w), d0
    rts
.L_4E18:
    neg.b d0
    move.w pitch_curve_table(pc,d0.w), d0
    neg.w d0
    rts
