/* command_stream_on: CCE's 234E-2557
 * Command 85: plays samples from sound memory on a pair of slots, or one. */
    .global command_stream_on
command_stream_on:
    lea 0x1890(a6), a3
    lea 0x1000(a6), a2
    move.b 0x0(a0), d7
    bpl.w .L_2488
    andi.w #0x7, d7
    add.w d7, d7
    move.b (a3,d7.w), d4
    bset #0x7, (a3,d7.w)
    andi.w #0x1f, d4
    lsl.w #0x6, d4
    move.b 0x1(a3,d7.w), d5
    bset #0x7, 0x1(a3,d7.w)
    andi.w #0x1f, d5
    lsl.w #0x6, d5
    move.b 0x0(a0), d0
    move.b d0, d7
    andi.w #0x7, d0
    ori.b #0x80, d0
    move.b d0, 0x34(a2,d4.w)
    move.b d0, 0x34(a2,d5.w)
    bset #0x7, 0x3b(a2,d4.w)
    bset #0x7, 0x3b(a2,d5.w)
    lsr.w #0x1, d4
    lsr.w #0x1, d5
    move.b #0x10, (a5,d4.w)
    move.b #0x10, (a5,d5.w)
    andi.w #0x10, d7
    ori.w #0x20, d7
    swap d7
    clr.w d7
    moveq #0, d0
    move.w d0, 0x4(a5,d4.w)
    move.w d0, 0x4(a5,d5.w)
    move.w 0x2(a0), d0
    lsl.l #0x4, d0
    or.l d7, d0
    move.l d0, (a5,d4.w)
    moveq #0, d1
    move.b d1, 0xc(a5,d4.w)
    move.b 0xa(a0), 0xd(a5,d4.w)
    move.w d1, 0xe(a5,d4.w)
    move.b d1, 0xc(a5,d5.w)
    move.b 0xa(a0), 0xd(a5,d5.w)
    move.w d1, 0xe(a5,d5.w)
    move.w d1, 0x12(a5,d4.w)
    move.w d1, 0x12(a5,d5.w)
    move.w 0x4(a0), d1
    subq.w #0x1, d1
    move.w d1, 0x6(a5,d4.w)
    move.w d1, 0x6(a5,d5.w)
    addq.l #0x1, d1
    add.l d1, d0
    btst #0x14, d7
    bne.s .L_2418
    add.l d1, d0
.L_2418:
    move.l d0, (a5,d5.w)
    move.b 0x1(a0), d0
    andi.b #0xe0, d0
    ori.b #0xf, d0
    btst #0x7, 0x1831(a6)
    beq.s .L_2434
    andi.b #0xf0, d0
.L_2434:
    move.b d0, 0x16(a5,d4.w)
    add.w d4, d4
    move.b d0, 0x4(a2,d4.w)
    lsr.w #0x1, d4
    ori.b #0x10, d0
    move.b d0, 0x16(a5,d5.w)
    add.w d5, d5
    move.b d0, 0x4(a2,d5.w)
    lsr.w #0x1, d5
    move.l #0x1f001f, d0
    move.l d0, 0x8(a5,d4.w)
    move.l d0, 0x8(a5,d5.w)
    move.b 0x8(a0), d0
    move.b d0, 0x15(a5,d4.w)
    move.b 0x9(a0), d0
    move.b d0, 0x15(a5,d5.w)
    move.w 0x6(a0), d0
    move.w d0, 0x10(a5,d4.w)
    move.w d0, 0x10(a5,d5.w)
    move.b #0x8, (a5,d4.w)
    move.b #0x18, (a5,d5.w)
    rts
.L_2488:
    andi.w #0x7, d7
    add.w d7, d7
    move.b (a3,d7.w), d4
    bset #0x7, (a3,d7.w)
    andi.w #0x1f, d4
    lsl.w #0x6, d4
    move.b 0x1(a3,d7.w), d5
    bclr #0x7, 0x1(a3,d7.w)
    andi.w #0x1f, d5
    lsl.w #0x6, d5
    move.b 0x0(a0), d0
    move.b d0, d7
    andi.w #0x7, d0
    ori.b #0x80, d0
    move.b d0, 0x34(a2,d4.w)
    bset #0x7, 0x3b(a2,d4.w)
    move.b 0x34(a2,d5.w), d0
    move.b #0x0, 0x34(a2,d5.w)
    bclr #0x7, 0x3b(a2,d5.w)
    lsr.w #0x1, d4
    lsr.w #0x1, d5
    move.b #0x10, (a5,d4.w)
    move.b #0x10, (a5,d5.w)
    andi.w #0x10, d7
    ori.w #0x20, d7
    swap d7
    clr.w d7
    moveq #0, d0
    move.w d0, 0x4(a5,d4.w)
    move.w 0x2(a0), d0
    lsl.l #0x4, d0
    or.l d7, d0
    move.l d0, (a5,d4.w)
    moveq #0, d1
    move.b d1, 0xc(a5,d4.w)
    move.b 0xa(a0), 0xd(a5,d4.w)
    move.w d1, 0xe(a5,d4.w)
    move.w d1, 0x12(a5,d4.w)
    move.w 0x4(a0), d1
    subq.w #0x1, d1
    move.w d1, 0x6(a5,d4.w)
    move.b 0x1(a0), d0
    btst #0x7, 0x1831(a6)
    beq.s .L_2532
    andi.b #0xf0, d0
.L_2532:
    move.b d0, 0x16(a5,d4.w)
    move.l #0x1f001f, 0x8(a5,d4.w)
    move.b 0x8(a0), 0x15(a5,d4.w)
    move.w 0x6(a0), 0x10(a5,d4.w)
    move.b #0x18, (a5,d4.w)
    add.w d4, d4
    move.b d0, 0x4(a2,d4.w)
    rts
