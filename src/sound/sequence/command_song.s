/* command_song: CCE's 29BA-2A75
 * Command 1: starts a song on a sequence. */
    .global command_song
command_song:
    moveq #0, d0
    move.b (a0), d0
    cmpi.w #0x7, d0
    bhi.w .L_2A6E
    bsr.w unpause_fade
    bsr.w release_sequence
    movem.l d0-d7/a0-a1, -(a7)
    movea.l #0x9900, a0
    movea.l a6, a1
    add.w d0, d0
    add.w d0, d0
    add.w d0, d0
    add.w d0, d0
    add.w d0, d0
    adda.w d0, a0
    adda.w d0, a0
    adda.w d0, a0
    add.w d0, d0
    add.w d0, d0
    add.w d0, d0
    add.w d0, d0
    adda.w d0, a1
    moveq #0, d1
    move.w d1, 0x1800(a6)
    move.w d1, 0x180a(a6)
    move.w d1, 0x40(a0)
    move.w d1, 0x42(a0)
    move.w d1, 0x44(a0)
    move.w d1, 0x46(a0)
    move.w d1, 0x4a(a0)
    moveq #15, d7
.L_2A14:
    moveq #0, d1
    move.b d1, 0x0(a1)
    move.b d1, 0x1(a1)
    move.b d1, 0x3(a1)
    move.l d1, 0x4(a1)
    move.w d1, 0x8(a1)
    moveq #127, d1
    move.w d1, 0x10(a1)
    move.w d1, 0x12(a1)
    move.w d1, 0x14(a1)
    move.w d1, 0x18(a1)
    move.w d1, 0x1a(a1)
    move.w a0, d1
    move.l d1, 0x1c(a1)
    adda.w #0x20, a1
    dbra d7, .L_2A14
    movem.l (a7)+, d0-d7/a0-a1
    move.b (a0)+, d0
    move.b (a0)+, d2
    move.b (a0)+, d3
    move.b d3, d1
    bsr.w find_song
    bcs.s .L_2A6E
    move.b d1, d3
    move.b (a0)+, d1
    move.b (a0)+, d2
    movea.l a2, a0
    moveq #0, d7
    bsr.w change_state
.L_2A6E:
    clr.w 0x7f4.w
    or.w d0, d0
    rts
