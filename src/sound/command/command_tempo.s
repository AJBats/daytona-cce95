/* command_tempo: CCE's 218E-219B
 * Command 7: changes a sequence's tempo. */
    .global command_tempo
command_tempo:
    move.b (a0)+, d0
    move.b (a0)+, d1
    move.w (a0)+, d2
    jsr set_tempo(pc)
    or.w d0, d0
    rts
