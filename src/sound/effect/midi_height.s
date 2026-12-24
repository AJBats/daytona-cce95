/* midi_height: CCE's 39AE-39C5
 * MIDI controller 83: height, as command 11. */
    .global midi_height
midi_height:
    lea position_bytes.l, a0
    move.b d3, d2
    move.b d2, 0x2(a0)
    move.b (a0), d0
    move.b 0x1(a0), d1
    bsr.w set_position
    rts
