/* midi_pressure: CCE's 33DE-33E5
 * Channel pressure isn't known: sets an error bit. */
    .global midi_pressure
midi_pressure:
    bset #0x3, 0x417.w
    rts
