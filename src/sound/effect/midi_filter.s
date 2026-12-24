/* midi_filter: CCE's 3974-397D
 * MIDI controller 80: a filter of the table, as command 12. */
    .global midi_filter
midi_filter:
    move.b d1, d0
    move.b d3, d1
    bsr.w set_filter
    rts
