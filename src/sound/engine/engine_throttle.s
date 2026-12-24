/* engine_throttle: CCE's 1994-19A9
 * Puts the throttle the race wrote (0-15) in a3. d6 is set if it changed. */
    .global engine_throttle
engine_throttle:
    move.w 0x6(a1), d0
    cmp.w 0x6(a3), d0
    beq.s .L_19A8
    andi.w #0xf, d0
    move.w d0, 0x6(a3)
    st d6
.L_19A8:
    rts
