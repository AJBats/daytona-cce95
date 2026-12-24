/* midi_expression: CCE's 3604-3617
 * MIDI controllers 2 and 11: a channel's second level. */
    .global midi_expression
midi_expression:
    andi.w #0x7f, d3
    move.w 0x1800(a6), d2
    move.w d1, d0
    lsl.w #0x5, d0
    add.w d2, d0
    move.w d3, 0x14(a6,d0.w)
    bra.s .L_362A
