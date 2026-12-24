/* unused_two_nibbles: CCE's 3264-3273
 * Two nibbles from a0 into d7. */
    .global unused_two_nibbles
unused_two_nibbles:
    clr.w d7
    move.b (a0)+, d7
    move.b (a0)+, d1
    lsl.b #0x4, d7
    andi.b #0xf, d1
    or.b d1, d7
    rts
