/* midi_distance: CCE's 3996-39AD
 * MIDI controller 82: distance, as command 11. */
    .global midi_distance
midi_distance:
    lea position_bytes.l, a0
    move.b d3, d1
    move.b d1, 0x1(a0)
    move.b (a0), d0
    move.b 0x2(a0), d2
    bsr.w set_position
    rts
