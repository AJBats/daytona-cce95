/* load_effect: CCE's 1304-1569
 * Loads an effect a step at a time: fades the effect returns down, then the DSP's coefficients,
 * addresses and program from the sound file. */
    .global load_effect
load_effect:
    move.b 0x1827(a6), d0
    andi.b #0x3, d0
    bne.w .L_1568
    moveq #0, d7
    move.b 0x1830(a6), d7
    move.b 0x1832(a6), d0
    beq.w .L_1568
    moveq #15, d7
    lea 0x17(a5), a0
.L_1324:
    move.b (a0), d1
    andi.b #0xe0, d1
    beq.s .L_1330
    subi.b #0x20, (a0)
.L_1330:
    lea 0x20(a0), a0
    dbra d7, .L_1324
    subq.b #0x1, 0x1832(a6)
    bne.w .L_1568
    lea 0x800(a5), a0
    moveq #0, d0
    move.w #0x5, d7
.L_134A:
    move.l d0, (a0)+
    move.l d0, (a0)+
    move.l d0, (a0)+
    move.l d0, (a0)+
    move.l d0, (a0)+
    move.l d0, (a0)+
    move.l d0, (a0)+
    move.l d0, (a0)+
    move.l d0, (a0)+
    move.l d0, (a0)+
    move.l d0, (a0)+
    move.l d0, (a0)+
    move.l d0, (a0)+
    move.l d0, (a0)+
    move.l d0, (a0)+
    move.l d0, (a0)+
    move.l d0, (a0)+
    move.l d0, (a0)+
    move.l d0, (a0)+
    move.l d0, (a0)+
    move.l d0, (a0)+
    move.l d0, (a0)+
    move.l d0, (a0)+
    move.l d0, (a0)+
    move.l d0, (a0)+
    move.l d0, (a0)+
    move.l d0, (a0)+
    move.l d0, (a0)+
    move.l d0, (a0)+
    move.l d0, (a0)+
    move.l d0, (a0)+
    move.l d0, (a0)+
    move.l d0, (a0)+
    move.l d0, (a0)+
    move.l d0, (a0)+
    move.l d0, (a0)+
    move.l d0, (a0)+
    move.l d0, (a0)+
    move.l d0, (a0)+
    move.l d0, (a0)+
    move.l d0, (a0)+
    move.l d0, (a0)+
    move.l d0, (a0)+
    move.l d0, (a0)+
    move.l d0, (a0)+
    move.l d0, (a0)+
    move.l d0, (a0)+
    move.l d0, (a0)+
    move.l d0, (a0)+
    move.l d0, (a0)+
    move.l d0, (a0)+
    move.l d0, (a0)+
    move.l d0, (a0)+
    move.l d0, (a0)+
    move.l d0, (a0)+
    move.l d0, (a0)+
    move.l d0, (a0)+
    move.l d0, (a0)+
    move.l d0, (a0)+
    move.l d0, (a0)+
    move.l d0, (a0)+
    move.l d0, (a0)+
    move.l d0, (a0)+
    move.l d0, (a0)+
    dbra d7, .L_134A
    movea.l 0x1858(a6), a0
    movea.l 0x1850(a6), a2
    move.l 0x1854(a6), d3
    move.l #0x60006000, d0
    lsr.l #0x4, d3
    beq.s .L_13F6
    subq.w #0x1, d3
    move.w d3, d3
    beq.s .L_13F6
.L_13EA:
    move.l d0, (a2)+
    move.l d0, (a2)+
    move.l d0, (a2)+
    move.l d0, (a2)+
    dbra d3, .L_13EA
.L_13F6:
    move.b 0x23(a0), d0
    move.b d0, 0x484.w
    cmpi.b #0x40, d0
    bcs.s .L_1412
    move.b 0x24(a0), 0x486.w
    move.b 0x25(a0), 0x487.w
    bra.s .L_1418
.L_1412:
    move.b 0x24(a0), 0x485.w
.L_1418:
    lea 0xec0(a5), a2
    moveq #0, d0
    move.l d0, (a2)+
    move.l d0, (a2)+
    move.l d0, (a2)+
    move.l d0, (a2)+
    move.l d0, (a2)+
    move.l d0, (a2)+
    move.l d0, (a2)+
    move.l d0, (a2)+
    move.l 0x1850(a6), d5
    move.b 0x20(a0), d0
    andi.w #0x3, d0
    lsl.w #0x7, d0
    lsl.l #0x3, d5
    swap d5
    or.w d5, d0
    move.w d0, 0x402(a5)
    move.w d0, 0x1808(a6)
    lea 0x40(a0), a2
    lea 0x700(a5), a3
    move.w #0x4, d7
.L_1456:
    move.l (a2)+, (a3)+
    move.l (a2)+, (a3)+
    move.l (a2)+, (a3)+
    move.l (a2)+, (a3)+
    move.l (a2)+, (a3)+
    move.l (a2)+, (a3)+
    move.l (a2)+, (a3)+
    move.l (a2)+, (a3)+
    move.l (a2)+, (a3)+
    move.l (a2)+, (a3)+
    move.l (a2)+, (a3)+
    move.l (a2)+, (a3)+
    move.l (a2)+, (a3)+
    move.l (a2)+, (a3)+
    move.l (a2)+, (a3)+
    move.l (a2)+, (a3)+
    move.l (a2)+, (a3)+
    move.l (a2)+, (a3)+
    move.l (a2)+, (a3)+
    move.l (a2)+, (a3)+
    move.l (a2)+, (a3)+
    move.l (a2)+, (a3)+
    move.l (a2)+, (a3)+
    move.l (a2)+, (a3)+
    move.l (a2)+, (a3)+
    move.l (a2)+, (a3)+
    move.l (a2)+, (a3)+
    move.l (a2)+, (a3)+
    move.l (a2)+, (a3)+
    move.l (a2)+, (a3)+
    move.l (a2)+, (a3)+
    move.l (a2)+, (a3)+
    move.l (a2)+, (a3)+
    move.l (a2)+, (a3)+
    move.l (a2)+, (a3)+
    move.l (a2)+, (a3)+
    move.l (a2)+, (a3)+
    move.l (a2)+, (a3)+
    move.l (a2)+, (a3)+
    move.l (a2)+, (a3)+
    move.l (a2)+, (a3)+
    move.l (a2)+, (a3)+
    move.l (a2)+, (a3)+
    move.l (a2)+, (a3)+
    move.l (a2)+, (a3)+
    move.l (a2)+, (a3)+
    move.l (a2)+, (a3)+
    move.l (a2)+, (a3)+
    move.l (a2)+, (a3)+
    move.l (a2)+, (a3)+
    move.l (a2)+, (a3)+
    move.l (a2)+, (a3)+
    move.l (a2)+, (a3)+
    move.l (a2)+, (a3)+
    move.l (a2)+, (a3)+
    move.l (a2)+, (a3)+
    move.l (a2)+, (a3)+
    move.l (a2)+, (a3)+
    move.l (a2)+, (a3)+
    move.l (a2)+, (a3)+
    move.l (a2)+, (a3)+
    move.l (a2)+, (a3)+
    move.l (a2)+, (a3)+
    move.l (a2)+, (a3)+
    dbra d7, .L_1456
    moveq #0, d4
    move.b 0x21(a0), d4
    move.b 0x20(a0), d2
    move.l #0x4000, d3
    andi.w #0x3, d2
    beq.s .L_14F2
    lsl.l d2, d3
.L_14F2:
    swap d5
    lsr.l #0x3, d5
    add.l d3, d5
    move.l d5, 0x1804(a6)
    movea.l d5, a0
    moveq #0, d0
    move.l d0, (a0)+
    move.l d0, (a0)+
    move.l d0, (a0)+
    move.l d0, (a0)+
    move.l d0, (a0)+
    move.l d0, (a0)+
    move.l d0, (a0)+
    move.l d0, (a0)+
    move.l d0, (a0)+
    move.l d0, (a0)+
    move.l d0, (a0)+
    move.l d0, (a0)+
    move.l d0, (a0)+
    move.l d0, (a0)+
    move.l d0, (a0)+
    move.l d0, (a0)+
    moveq #0, d0
    add.w d0, d0
    add.w d4, d0
    add.w d4, d0
    add.w d4, d0
    add.w d4, d0
    add.w d4, d0
    move.l d0, d4
    beq.s .L_1560
    add.w d4, d4
    add.w d4, d4
    add.w d4, d4
    add.w d4, d4
    subq.w #0x1, d4
.L_153C:
    move.l (a2)+, (a0)+
    move.l (a2)+, (a0)+
    move.l (a2)+, (a0)+
    move.l (a2)+, (a0)+
    move.l (a2)+, (a0)+
    move.l (a2)+, (a0)+
    move.l (a2)+, (a0)+
    move.l (a2)+, (a0)+
    move.l (a2)+, (a0)+
    move.l (a2)+, (a0)+
    move.l (a2)+, (a0)+
    move.l (a2)+, (a0)+
    move.l (a2)+, (a0)+
    move.l (a2)+, (a0)+
    move.l (a2)+, (a0)+
    move.l (a2)+, (a0)+
    dbra d4, .L_153C
.L_1560:
    move.l a2, 0x182c(a6)
    jmp write_effect_returns(pc)
.L_1568:
    rts
