/* release_pitch_envelope: CCE's 421E-4275
 * Puts a slot's pitch envelope in its last stage. */
    .global release_pitch_envelope
release_pitch_envelope:
    move.b #0x6, 0x2e(a4)
    movea.l 0x30(a4), a1
    addq.w #0x8, a1
    move.b (a1)+, d0
    beq.s .L_4270
    bsr.w sign_bit_square
    moveq #0, d6
    move.w d0, d6
    swap d6
    asr.l #0x4, d6
    move.b (a1), d0
    bsr.w pitch_curve
    moveq #0, d5
    move.w d0, d5
    swap d5
    move.l #0x80000000, d0
    move.l d5, 0x28(a4)
    add.l d0, d5
    move.l 0x20(a4), d3
    add.l d0, d3
    cmp.l d3, d5
    beq.s .L_4270
    bcc.s .L_4264
    move.l d6, d6
    bmi.s .L_426A
    bra.s .L_4268
.L_4264:
    move.l d6, d6
    bpl.s .L_426A
.L_4268:
    neg.l d6
.L_426A:
    move.l d6, 0x24(a4)
    rts
.L_4270:
    addq.b #0x1, 0x2e(a4)
    rts
