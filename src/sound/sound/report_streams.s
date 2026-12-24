/* report_streams: CCE's 57D2-5845
 * Every eighth time: how far command 85's sounds are, to 0x7A0. Rings the main CPU if it asked to be. */
    .global report_streams
report_streams:
    subq.b #0x1, 0x4(a4)
    bcc.w .L_5844
    move.b #0x7, 0x4(a4)
    movea.l #0x7000, a0
    adda.l #0x1890, a0
    movea.w #0x700, a1
    adda.l #0xa0, a1
    moveq #0, d0
    moveq #0, d1
    moveq #7, d7
.L_57FC:
    bsr.w stream_position
    adda.l #0x2, a0
    adda.l #0x2, a1
    addq.b #0x1, d0
    dbra d7, .L_57FC
    movea.w #0x480, a0
    btst #0x7, 0x0(a0)
    beq.w .L_5844
    tst.b d1
    beq.w .L_5844
    move.b d1, 0x2(a0)
    move.b #0x1, 0x1(a0)
    lea 0x100000.l, a1
    move.w #0x20, 0x42a(a1)
    nop
    move.w #0x20, 0x42c(a1)
.L_5844:
    rts
