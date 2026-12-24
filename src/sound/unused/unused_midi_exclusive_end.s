/* unused_midi_exclusive_end: CCE's 30E4-3141
 * The end of an exclusive message: checks its header (43 79 00) and goes by the table after it. */
    .global unused_midi_exclusive_end
unused_midi_exclusive_end:
    move.b #0x0, 0x183e(a6)
    movea.l #0x9400, a0
    move.b (a0)+, d0
    move.b (a0)+, d0
    cmpi.b #0x43, d0
    bne.s .L_3126
    move.b (a0)+, d0
    cmpi.b #0x79, d0
    bne.s .L_3126
    move.b (a0)+, d0
    cmpi.b #0x0, d0
    bne.s .L_3126
    move.b (a0)+, d0
    cmpi.b #0x1, d0
    bne.s .L_3126
    move.b (a0)+, d0
    cmpi.b #0x8, d0
    bcc.s .L_3126
    andi.w #0x7, d0
    add.w d0, d0
    movea.w unused_midi_exclusive_table(pc,d0.w), a0
    jmp (a0)
.L_3126:
    bset #0x2, 0x420.w
    bsr.w unused_midi_refuse
    rts
    .global unused_midi_exclusive_table
unused_midi_exclusive_table:
    .2byte unused_midi_dump
    .2byte unused_midi_write
    .2byte unused_midi_refuse
    .2byte unused_midi_refuse
    .2byte start
    .2byte unused_midi_refuse
    .2byte unused_midi_refuse
    .2byte unused_midi_command
