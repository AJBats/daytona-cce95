/* command_map: CCE's 1E14-1E25
 * Command 8: another sound map. The main CPU has it done once a sound file is loaded, so from here on tone bank
 * 0's code may be called (step_engine_and_tyres). */
    .global command_map
command_map:
    move.b (a0)+, d0
    andi.w #0xff, d0
    bsr.w load_map
    bsr.w reset_channels
    /* == Ultimate: tyre sounds == */
    st 0x4e3.w
    or.w d0, d0
    rts
