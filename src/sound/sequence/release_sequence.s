/* release_sequence: CCE's 5926-59B5
 * Ends the notes a sequence plays, the pedal's too. */
    .global release_sequence
release_sequence:
    movem.l d0-d7/a0-a6, -(a7)
    add.w d0, d0
    add.w d0, d0
    add.w d0, d0
    add.w d0, d0
    add.w d0, d0
    add.w d0, d0
    add.w d0, d0
    add.w d0, d0
    add.w d0, d0
    move.w d0, 0x1800(a6)
    moveq #15, d7
    moveq #0, d5
.L_5944:
    bclr #0x6, 0x3(a6,d5.w)
    addi.w #0x20, d5
    dbra d7, .L_5944
    moveq #31, d7
    movea.l #0x8000, a4
    movea.l #0x100000, a5
.L_5960:
    move.b 0x34(a4), d6
    bmi.w .L_59A4
    move.b 0x0(a4), d6
    bmi.w .L_59A4
    move.w 0x6(a4), d6
    cmp.w 0x1800(a6), d6
    bne.w .L_59A4
    bclr #0x3, 0x5(a4)
    bclr #0x1, 0x5(a4)
    btst #0x6, 0x0(a4)
    beq.s .L_5994
    bsr.w release_pitch_envelope
.L_5994:
    move.b 0x0(a5), d5
    andi.b #0x7, d5
    ori.b #0x10, d5
    move.b d5, 0x0(a5)
.L_59A4:
    adda.w #0x40, a4
    adda.w #0x20, a5
    dbra d7, .L_5960
    movem.l (a7)+, d0-d7/a0-a6
    rts
