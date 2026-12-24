/* command_pause: CCE's 2AEE-2B1D
 * Command 3: pauses a sequence. */
    .global command_pause
command_pause:
    moveq #0, d0
    move.b (a0)+, d0
    cmpi.w #0x7, d0
    bhi.w .L_2B1C
    move.l d0, -(a7)
    movea.l #0x9900, a1
    lsl.w #0x5, d0
    adda.w d0, a1
    adda.w d0, a1
    adda.w d0, a1
    st 0x4c(a1)
    move.l (a7)+, d0
    bsr.w release_sequence
    moveq #10, d7
    bsr.w change_state
    or.w d0, d0
.L_2B1C:
    rts
