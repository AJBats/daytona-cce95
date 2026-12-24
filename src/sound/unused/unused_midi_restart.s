/* unused_midi_restart: CCE's 30E0-30E3
 * System reset: starts the driver over. */
    .global unused_midi_restart
unused_midi_restart:
    bra.w start
