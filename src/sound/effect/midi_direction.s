/* midi_direction: CCE's 397E-3995
 * MIDI controller 81: direction, as command 11. */
    .global midi_direction
midi_direction:
    lea position_bytes.l, a0
    move.b d3, d0
    move.b d0, (a0)
    move.b 0x1(a0), d1
    move.b 0x2(a0), d2
    bsr.w set_position
    rts
