/* pause_fading: CCE's 5460-547F
 * State 2 to state 4: paused. */
    .global pause_fading
pause_fading:
    move.b #0x4, 0x2(a6)
.L_5466:
    bset #0x6, (a6)
    move.b #0x0, d7
    bsr.w end_notes
    move.b #0x0, 0x3(a6)
    bsr.w report_state
    or.w d0, d0
    rts
