/* midi_mixer: CCE's 1D74-1E13
 * MIDI controller 16: a channel's mixer table. */
    .global midi_mixer
midi_mixer:
    move.w 0x1800(a6), d2
    lsl.w #0x5, d1
    add.w d1, d2
    move.l 0x4(a6,d2.w), d0
    beq.w .L_1E02
    move.l d0, 0x184c(a6)
    andi.w #0x7f, d3
    move.w d3, 0x1848(a6)
.L_1D90:
    move.l 0x184c(a6), d0
    beq.s .L_1DF8
    movea.l d0, a0
    move.w 0x1848(a6), d0
    movea.l a0, a1
    adda.w 0x2(a0), a1
    adda.w 0x0(a0), a0
    add.w d0, d0
    adda.w d0, a0
    lsl.w #0x3, d0
    adda.w d0, a0
    cmpa.l a1, a0
    bcc.s .L_1DF8
    lea 0x187e(a6), a2
    move.l (a0)+, (a2)+
    move.l (a0)+, (a2)+
    move.l (a0)+, (a2)+
    move.l (a0)+, (a2)+
    .global write_effect_returns
write_effect_returns:
    move.b 0x1832(a6), d0
    bne.s .L_1DDE
    lea 0x187e(a6), a0
    moveq #15, d7
    move.b 0x1831(a6), d4
    bmi.s .L_1DE0
    clr.w d4
.L_1DD2:
    move.b (a0)+, 0x17(a5,d4.w)
    addi.w #0x20, d4
    dbra d7, .L_1DD2
.L_1DDE:
    rts
.L_1DE0:
    clr.w d4
.L_1DE2:
    move.b (a0)+, d0
    andi.b #0xe0, d0
    move.b d0, 0x17(a5,d4.w)
    addi.w #0x20, d4
    dbra d7, .L_1DE2
    or.w d0, d0
    rts
.L_1DF8:
    bset #0x0, 0x423.w
    jmp clear_effect_returns(pc)
.L_1E02:
    bset #0x3, 0x423.w
    move.b #0x89, d0
    bsr.w report_note_error
    jmp clear_effect_returns(pc)
