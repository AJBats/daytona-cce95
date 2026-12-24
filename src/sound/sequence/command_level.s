/* command_level: CCE's 2B56-2BD3
 * Command 5: a sequence's level, at once or over a time. */
    .global command_level
command_level:
    movem.l a1-a2, -(a7)
    movea.l #0x9900, a1
    movea.w #0x780, a2
    moveq #0, d0
    moveq #0, d1
    moveq #0, d2
    move.b (a0)+, d0
    cmpi.w #0x7, d0
    bhi.w .L_2BCC
    add.w d0, d0
    adda.w d0, a2
    add.w d0, d0
    add.w d0, d0
    add.w d0, d0
    add.w d0, d0
    adda.w d0, a1
    adda.w d0, a1
    adda.w d0, a1
    lsl.w #0x4, d0
    moveq #0, d1
    move.b (a0)+, d1
    move.w d1, 0x42(a1)
    move.b (a0)+, d2
    beq.s .L_2BB4
    move.w d2, 0x44(a1)
    move.w d2, 0x46(a1)
    moveq #0, d3
    moveq #1, d2
    sub.w 0x48(a1), d1
    beq.w .L_2BCC
    addx.w d3, d3
    add.w d3, d3
    sub.w d3, d2
    move.w d2, 0x40(a1)
    bra.s .L_2BCC
.L_2BB4:
    tst.w d1
    beq.s .L_2BCC
    clr.w 0x40(a1)
    bclr #0x2, (a2)
    move.w 0x42(a1), d1
    move.w d1, 0x48(a1)
    bsr.w apply_level
.L_2BCC:
    movem.l (a7)+, a1-a2
    or.w d0, d0
    rts
