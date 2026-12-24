/* midi_effect_pan: CCE's 3504-353B
 * MIDI controllers 17 and 70: an effect return's pan. */
    .global midi_effect_pan
midi_effect_pan:
    andi.b #0x7f, d3
    lsr.b #0x2, d3
    subi.b #0x10, d3
    bcc.s .L_3516
    not.b d3
    addi.b #0x10, d3
.L_3516:
    move.b 0x1831(a6), d2
    bpl.s .L_3520
    andi.b #0xe0, d3
.L_3520:
    move.w d1, d2
    addi.w #0x187e, d2
    move.b (a6,d2.w), d0
    andi.b #0xe0, d0
    or.b d0, d3
    move.b d3, (a6,d2.w)
    lsl.w #0x5, d1
    move.b d3, 0x17(a5,d1.w)
    rts
