/* start_pitch_envelope: CCE's 404A-40DB
 * Sets a slot's pitch envelope up from the sound file. */
    .global start_pitch_envelope
start_pitch_envelope:
    move.b #0x1, 0x2e(a4)
    moveq #0, d6
    movea.l note_at_work + 4.l, a1
    move.w 0x4(a1), d6
    adda.l d6, a1
    moveq #0, d2
    move.b 0x1e(a2), d2
    add.w d2, d2
    adda.w d2, a1
    add.w d2, d2
    add.w d2, d2
    adda.w d2, a1
    move.l a1, 0x30(a4)
    moveq #0, d0
    move.b (a1)+, d0
    add.w d0, d0
    lea square_table(pc), a0
    move.w (a0,d0.w), d0
    lsr.w #0x2, d0
    move.w d0, 0x2c(a4)
    moveq #0, d0
    move.l d0, 0x28(a4)
    move.l d0, 0x24(a4)
    move.l d0, 0x20(a4)
    move.b (a1)+, d0
    bsr.w pitch_curve
    move.w d0, d5
    bset #0x6, 0x0(a4)
    rts
.L_40A4:
    bset #0x5, 0x417.w
    rts
.L_40AC:
    bset #0x6, 0x417.w
    rts
.L_40B4:
    move.b #0x88, d0
    bsr.w report_note_error
    rts
.L_40BE:
    bset #0x0, 0x421.w
    rts
.L_40C6:
    bset #0x1, 0x421.w
    rts
.L_40CE:
    move.l d0, -(a7)
    move.b #0x8a, d0
    bsr.w report_note_error
    move.l (a7)+, d0
    rts
