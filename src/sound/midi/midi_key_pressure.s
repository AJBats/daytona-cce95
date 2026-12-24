/* midi_key_pressure: CCE's 33D6-33DD
 * Key pressure isn't known: sets an error bit. */
    .global midi_key_pressure
midi_key_pressure:
    bset #0x2, 0x417.w
    rts
