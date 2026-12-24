/* command_position: CCE's 2688-2693
 * Command 11: direction, distance and height for the effect that places a sound. */
    .global command_position
command_position:
    move.b (a0)+, d0
    move.b (a0)+, d1
    move.b (a0)+, d2
    bsr.w set_position
    rts
