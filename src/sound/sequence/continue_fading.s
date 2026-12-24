/* continue_fading: CCE's 54A8-54BF
 * State 4 back to state 2. */
    .global continue_fading
continue_fading:
    move.b #0x2, 0x2(a6)
.L_54AE:
    bclr #0x6, (a6)
    move.b #0x0, 0x3(a6)
    bsr.w report_state
    or.w d0, d0
    rts
