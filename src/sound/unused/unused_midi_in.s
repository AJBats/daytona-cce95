/* unused_midi_in: CCE's 2FEA-3027
 * A byte that came from MIDI: status or data. It goes from step to step by an address at 0xC(a1).
 * Nothing leads to it, so the driver takes no MIDI from outside. */
    .global unused_midi_in
unused_midi_in:
    lea 0x18a0(a6), a1
    tst.b d0
    bmi.s .L_3008
    tst.b 0x183e(a6)
    bne.w .L_314A
    move.l 0xc(a1), d1
    beq.w .L_3006
    movea.l d1, a0
    jmp (a0)
.L_3006:
    rts
.L_3008:
    move.w d0, -(a7)
    andi.w #0x70, d0
    lsr.w #0x3, d0
    movea.w unused_midi_status_table(pc,d0.w), a0
    move.w (a7)+, d0
    jmp (a0)
    .global unused_midi_status_table
unused_midi_status_table:
    .2byte unused_midi_3
    .2byte unused_midi_3
    .2byte unused_midi_3
    .2byte unused_midi_3
    .2byte unused_midi_2
    .2byte unused_midi_2
    .2byte unused_midi_3
    .2byte unused_midi_system
