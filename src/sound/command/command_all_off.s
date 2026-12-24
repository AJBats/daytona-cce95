/* command_all_off: CCE's 217E-218D
 * Command 6: stops all sequences. */
    .global command_all_off
command_all_off:
    bsr.w stop_all
    bsr.w release_all
    bsr.w reset_sequences
    or.w d0, d0
    rts
