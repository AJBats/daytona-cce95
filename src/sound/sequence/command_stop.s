/* command_stop: CCE's 2A76-2AED
 * Command 2: stops a sequence. */
    .global command_stop
command_stop:
    moveq #0, d0
    move.b (a0)+, d0
    cmpi.w #0x7, d0
    bhi.w .L_2AEC
    movea.w #0x781, a1
    adda.w d0, a1
    adda.w d0, a1
    sf (a1)
    bsr.w unpause_fade
    bsr.w release_sequence
    move.b (a0)+, d1
    move.w d0, d3
    bsr.w find_song
    movea.l a2, a0
    movem.l d0-d1/a6, -(a7)
    moveq #5, d7
    bsr.w change_state
    movem.l (a7)+, d0-d1/a6
    move.b d1, d1
    bpl.s .L_2AEC
    lsl.b #0x5, d0
    movea.l #0x9900, a1
    adda.w d0, a1
    adda.w d0, a1
    adda.w d0, a1
    clr.w 0x40(a1)
    move.w sr, -(a7)
    ori.w #0x2700, sr
    moveq #0, d1
    move.b 0x1840(a6), d1
    addq.b #0x1, 0x1840(a6)
    lea 0x1a00(a6), a0
    add.w d1, d1
    add.w d1, d1
    adda.w d1, a0
    move.b #0x3, (a0)+
    move.b d0, (a0)+
    move.b #0x78, (a0)+
    move.b #0x40, (a0)+
    move.w (a7)+, sr
.L_2AEC:
    rts
