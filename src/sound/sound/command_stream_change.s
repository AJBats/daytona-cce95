/* command_stream_change: CCE's 2558-260D
 * Command 8A: level, pitch and effect of what command 85 plays. */
    .global command_stream_change
command_stream_change:
    lea 0x1000(a6), a2
    lea 0x1890(a6), a3
    move.b 0x0(a0), d7
    andi.w #0x7, d7
    add.w d7, d7
    move.b (a3,d7.w), d4
    bpl.s .L_25D6
    move.b 0x1(a3,d7.w), d5
    bpl.s .L_25D8
    andi.w #0x1f, d4
    andi.w #0x1f, d5
    lsl.w #0x5, d4
    lsl.w #0x5, d5
    move.b 0x1(a0), d0
    andi.b #0xe0, d0
    btst #0x7, 0x1831(a6)
    bne.s .L_2596
    ori.b #0xf, d0
.L_2596:
    move.b d0, 0x16(a5,d4.w)
    move.b 0x6(a0), 0xd(a5,d4.w)
    add.w d4, d4
    move.b d0, 0x4(a2,d4.w)
    lsr.w #0x1, d4
    ori.b #0x10, d0
    move.b d0, 0x16(a5,d5.w)
    move.b 0x6(a0), 0xd(a5,d5.w)
    add.w d5, d5
    move.b d0, 0x4(a2,d5.w)
    lsr.w #0x1, d5
    move.w 0x2(a0), d0
    move.w d0, 0x10(a5,d4.w)
    move.w d0, 0x10(a5,d5.w)
    move.b 0x4(a0), 0x15(a5,d4.w)
    move.b 0x5(a0), 0x15(a5,d5.w)
.L_25D6:
    rts
.L_25D8:
    andi.w #0x1f, d4
    lsl.w #0x5, d4
    move.b 0x1(a0), d0
    btst #0x7, 0x1831(a6)
    beq.s .L_25EE
    andi.b #0xe0, d0
.L_25EE:
    move.b d0, 0x16(a5,d4.w)
    move.b 0x6(a0), 0xd(a5,d4.w)
    add.w d4, d4
    move.b d0, 0x4(a2,d4.w)
    lsr.w #0x1, d4
    move.w 0x2(a0), 0x10(a5,d4.w)
    move.b 0x4(a0), 0x15(a5,d4.w)
    rts
