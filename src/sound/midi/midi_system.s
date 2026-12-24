/* midi_system: CCE's 33E6-33ED
 * System messages aren't known here: sets an error bit. */
    .global midi_system
midi_system:
    bset #0x4, 0x417.w
    rts
