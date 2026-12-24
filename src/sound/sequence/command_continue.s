/* command_continue: CCE's 2B1E-2B39
 * Command 4: goes on with a paused sequence. */
    .global command_continue
command_continue:
    moveq #0, d0
    move.b (a0)+, d0
    cmpi.w #0x7, d0
    bhi.w .L_2B38
    bsr.s unpause_fade
    bsr.w release_sequence
    moveq #15, d7
    bsr.w change_state
    or.w d0, d0
.L_2B38:
    rts
