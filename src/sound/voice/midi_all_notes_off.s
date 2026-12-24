/* midi_all_notes_off: CCE's 35B6-3603
 * MIDI controller 123: turns every slot off. */
    .global midi_all_notes_off
midi_all_notes_off:
    move.w #0x91, d0
    bsr.w report_note_error
    .global all_slots_off
all_slots_off:
    movem.l d0-d7/a0-a6, -(a7)
    moveq #31, d7
    lea 0x1000(a6), a4
    movea.l #0x100000, a5
.L_35CE:
    clr.w 0x3a(a4)
    clr.b 0x0(a4)
    move.b (a5), d0
    andi.b #0x7, d0
    ori.b #0x10, d0
    move.b d0, (a5)
    adda.w #0x40, a4
    adda.w #0x20, a5
    dbra d7, .L_35CE
    movea.l a6, a0
    moveq #15, d7
.L_35F2:
    sf 0x3(a0)
    adda.w #0x20, a0
    dbra d7, .L_35F2
    movem.l (a7)+, d0-d7/a0-a6
    rts
