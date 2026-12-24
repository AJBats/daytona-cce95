/* midi_effect_level: CCE's 353C-3565
 * MIDI controller 71: an effect return's level. */
    .global midi_effect_level
midi_effect_level:
    cmpi.b #0x12, d1
    bcc.w .L_3564
    andi.b #0x70, d3
    add.b d3, d3
    move.w d1, d2
    addi.w #0x187e, d2
    move.b (a6,d2.w), d0
    andi.b #0x1f, d0
    or.b d0, d3
    move.b d3, (a6,d2.w)
    lsl.w #0x5, d1
    move.b d3, 0x17(a5,d1.w)
.L_3564:
    rts
