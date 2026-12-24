/* command_sequence_pan: CCE's 2224-22AB
 * Command E: a pan for a whole sequence. */
    .global command_sequence_pan
command_sequence_pan:
    lea 0x7000.w, a6
    move.w (a0), d0
    andi.w #0x700, d0
    add.w d0, d0
    move.b 0x1(a0), d1
    bpl.s .L_224A
    lea 0x1(a6,d0.w), a0
    moveq #15, d7
    moveq #63, d0
.L_223E:
    and.b d0, (a0)
    lea 0x20(a0), a0
    dbra d7, .L_223E
    rts
.L_224A:
    lsr.b #0x2, d1
    subi.b #0x10, d1
    bcc.s .L_2258
    not.b d1
    addi.b #0x10, d1
.L_2258:
    move.b d1, d3
    ori.b #0xc0, d1
    lea 0x1(a6,d0.w), a1
    moveq #15, d7
.L_2264:
    move.b d1, (a1)
    lea 0x20(a1), a1
    dbra d7, .L_2264
    move.b 0x1831(a6), d4
    bpl.s .L_2276
    moveq #0, d3
.L_2276:
    lea 0x1000(a6), a0
    moveq #31, d7
    moveq #0, d4
.L_227E:
    cmp.w 0x6(a0,d4.w), d0
    bne.s .L_22A2
    btst #0x7, 0x34(a0,d4.w)
    bne.s .L_22A2
    lsr.w #0x1, d4
    move.b 0x16(a5,d4.w), d2
    andi.b #0xe0, d2
    or.b d3, d2
    move.b d2, 0x16(a5,d4.w)
    add.w d4, d4
    move.b d2, 0x4(a0,d4.w)
.L_22A2:
    addi.w #0x40, d4
    dbra d7, .L_227E
    rts
