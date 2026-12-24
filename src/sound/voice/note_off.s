/* note_off: CCE's 4102-421D
 * MIDI note off: ends the slots that play the key, unless the pedal holds them. */
    .global note_off
note_off:
    move.b d1, note_at_work.l
    move.b d2, note_at_work + 1.l
    lea 0x1000(a6), a4
    movem.l a4-a5, -(a7)
    moveq #0, d0
    move.w d0, -(a7)
    moveq #31, d7
    moveq #0, d4
.L_411E:
    btst #0x3, 0x3b(a4)
    beq.s .L_418E
    move.b 0x0(a4), d6
    bmi.w .L_418E
    move.w 0x6(a4), d6
    cmp.w 0x1800(a6), d6
    bne.w .L_418E
    move.b note_at_work.l, d0
    cmp.b 0x2(a4), d0
    bne.w .L_418E
    move.b note_at_work + 1.l, d0
    cmp.b 0x3(a4), d0
    bne.w .L_418E
    move.b 0x34(a4), d6
    bmi.w .L_418E
    move.w 0x180a(a6), d6
    btst #0x6, 0x3(a6,d6.w)
    bne.w .L_4184
    btst #0x6, 0x0(a4)
    beq.s .L_4178
    bsr.w release_pitch_envelope
.L_4178:
    move.b (a5), d5
    andi.b #0x7, d5
    ori.b #0x10, d5
    move.b d5, (a5)
.L_4184:
    bclr #0x3, 0x3b(a4)
    move.w d4, 0x2(a7)
.L_418E:
    addi.w #0x40, d4
    adda.w #0x40, a4
    adda.w #0x20, a5
    dbra d7, .L_411E
    move.w (a7)+, d4
    beq.w .L_4218
    move.b note_at_work.l, d1
    lea 0x1e00(a6), a2
    clr.w d6
    move.b 0x1830(a6), d6
    beq.s .L_4218
    movea.l 0x182c(a6), a1
    subq.w #0x1, d6
    andi.w #0x1f, d6
.L_41C0:
    cmp.b (a1), d1
    bne.s .L_420C
    move.b 0x1(a1), d0
    cmpi.b #0x8, d0
    beq.s .L_4206
    bcs.s .L_420C
    move.b #0x6, 0x6(a2)
    move.w 0x2(a2), d4
    move.b 0xf(a1), d0
    lsl.w #0x8, d0
    addi.w #0x8000, d0
    move.w d0, 0xe(a2)
    cmp.w d0, d4
    bcc.s .L_41F4
    move.b 0xe(a1), d0
    bpl.s .L_41FC
    bra.s .L_41FA
.L_41F4:
    move.b 0xe(a1), d0
    bmi.s .L_41FC
.L_41FA:
    neg.b d0
.L_41FC:
    bsr.w signed_square
    move.w d0, 0x4(a2)
    bra.s .L_420C
.L_4206:
    move.w #0x0, 0x4(a2)
.L_420C:
    lea 0x18(a1), a1
    lea 0x10(a2), a2
    dbra d6, .L_41C0
.L_4218:
    movem.l (a7)+, a4-a5
    rts
