/* step_slots: CCE's 156A-15E3
 * Every tick, for the 32 slots: vibrato and pitch envelope, and writes the pitch if it changed. */
    .global step_slots
step_slots:
    lea 0x1000(a6), a4
    movem.l a4-a5, -(a7)
    moveq #31, d7
.L_1574:
    move.b 0x34(a4), d0
    bmi.w .L_15D2
    move.b 0x0(a4), d0
    bmi.w .L_15D2
    moveq #0, d5
    move.b 0x2(a4), d5
    lsl.w #0x5, d5
    or.w 0x6(a4), d5
    move.w 0x8(a6,d5.w), d5
    move.l 0x8(a4), d0
    bne.w .L_15A0
    bra.w .L_15D2
.L_15A0:
    movea.l d0, a2
    btst #0x5, 0x0(a4)
    beq.w .L_15B0
    bsr.w step_vibrato
.L_15B0:
    btst #0x6, 0x0(a4)
    beq.w .L_15BE
    bsr.w step_pitch_envelope
.L_15BE:
    cmp.w 0x38(a4), d5
    bne.w .L_15CA
    bra.w .L_15D2
.L_15CA:
    move.w d5, 0x38(a4)
    bsr.w write_pitch
.L_15D2:
    adda.w #0x40, a4
    adda.w #0x20, a5
    dbra d7, .L_1574
    movem.l (a7)+, a4-a5
    rts
