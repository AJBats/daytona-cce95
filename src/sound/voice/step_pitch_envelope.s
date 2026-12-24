/* step_pitch_envelope: CCE's 168A-177F
 * One slot's pitch envelope: four stages from the sound file's table, then release. d5 is the pitch,
 * changed. */
    .global step_pitch_envelope
step_pitch_envelope:
    moveq #0, d0
    move.b 0x2e(a4), d0
    move.l #0x80000000, d1
    andi.w #0x7, d0
    add.w d0, d0
    add.w d0, d0
    jmp .L_16A2(pc,d0.w)
.L_16A2:
    rts
    rts
.L_16A6:
    bra.w .L_16C2
.L_16AA:
    bra.w .L_16D0
.L_16AE:
    bra.w .L_16D8
.L_16B2:
    bra.w .L_16E0
.L_16B6:
    bra.w .L_1740
.L_16BA:
    bra.w .L_1748
.L_16BE:
    bra.w .L_1740
.L_16C2:
    subq.w #0x4, 0x2c(a4)
    bcc.s .L_1742
    movea.l 0x30(a4), a1
    addq.w #0x2, a1
    bra.s .L_170C
.L_16D0:
    movea.l 0x30(a4), a1
    addq.w #0x4, a1
    bra.s .L_16E6
.L_16D8:
    movea.l 0x30(a4), a1
    addq.w #0x6, a1
    bra.s .L_16E6
.L_16E0:
    movea.l 0x30(a4), a1
    addq.w #0x8, a1
.L_16E6:
    move.l 0x20(a4), d0
    move.l 0x28(a4), d2
    add.l d1, d0
    add.l d1, d2
    move.l 0x24(a4), d6
    bpl.s .L_1700
    add.l d6, d0
    cmp.l d0, d2
    bcs.s .L_1738
    bra.s .L_1706
.L_1700:
    add.l d6, d0
    cmp.l d2, d0
    bcs.s .L_1738
.L_1706:
    sub.l d1, d2
    move.l d2, 0x20(a4)
.L_170C:
    addq.b #0x1, 0x2e(a4)
    move.b (a1)+, d0
    bne.s .L_171A
    move.b (a1)+, d0
    beq.w step_pitch_envelope
.L_171A:
    bsr.w sign_bit_square
    swap d0
    clr.w d0
    asr.l #0x4, d0
    move.l d0, 0x24(a4)
    move.b (a1), d0
    jsr pitch_curve(pc)
    swap d0
    clr.w d0
    move.l d0, 0x28(a4)
    bra.s .L_1742
.L_1738:
    sub.l d1, d0
    move.l d0, 0x20(a4)
    bra.s .L_1742
.L_1740:
    nop
.L_1742:
    add.w 0x20(a4), d5
    rts
.L_1748:
    move.l 0x20(a4), d0
    move.l 0x28(a4), d2
    add.l d1, d0
    add.l d1, d2
    move.l 0x24(a4), d6
    bpl.s .L_1762
    add.l d6, d0
    cmp.l d0, d2
    bcs.s .L_1774
    bra.s .L_1768
.L_1762:
    add.l d6, d0
    cmp.l d2, d0
    bcs.s .L_1774
.L_1768:
    sub.l d1, d2
    move.l d2, 0x20(a4)
    addq.b #0x1, 0x2e(a4)
    bra.s .L_177A
.L_1774:
    sub.l d1, d0
    move.l d0, 0x20(a4)
.L_177A:
    add.w 0x20(a4), d5
    rts
