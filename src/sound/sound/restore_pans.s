/* restore_pans: CCE's 12BA-12DF
 * Writes every slot's pan and level back: stereo. */
    .global restore_pans
restore_pans:
    bsr.w write_effect_returns
    moveq #0, d4
    lea 0x1000(a6), a4
    moveq #31, d7
.L_12C6:
    move.w 0x6(a4,d4.w), d5
    move.b 0x4(a4,d4.w), d6
    lsr.w #0x1, d4
    move.b d6, 0x16(a5,d4.w)
    add.w d4, d4
    addi.w #0x40, d4
    dbra d7, .L_12C6
    rts
