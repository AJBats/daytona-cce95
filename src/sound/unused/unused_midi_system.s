/* unused_midi_system: CCE's 30B2-30DD
 * A system message: goes by the table after it. */
    .global unused_midi_system
unused_midi_system:
    andi.w #0xf, d0
    add.w d0, d0
    movea.w unused_midi_system_table(pc,d0.w), a0
    jmp (a0)
    .global unused_midi_system_table
unused_midi_system_table:
    .2byte unused_midi_exclusive
    .2byte unused_midi_ignore
    .2byte unused_midi_ignore
    .2byte unused_midi_ignore
    .2byte unused_midi_ignore
    .2byte unused_midi_ignore
    .2byte unused_midi_ignore
    .2byte unused_midi_exclusive_end
    .2byte unused_midi_ignore
    .2byte unused_midi_ignore
    .2byte unused_midi_ignore
    .2byte unused_midi_ignore
    .2byte unused_midi_ignore
    .2byte unused_midi_ignore
    .2byte unused_midi_ignore
    .2byte unused_midi_restart
