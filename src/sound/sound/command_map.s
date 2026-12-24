/* command_map: CCE's 1E14-1E25
 * Command 8: another sound map. */
    .global command_map
command_map:
    move.b (a0)+, d0
    andi.w #0xff, d0
    bsr.w load_map
    bsr.w reset_channels
    or.w d0, d0
    rts
