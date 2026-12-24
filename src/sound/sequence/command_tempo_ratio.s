/* command_tempo_ratio: CCE's 29AC-29B9
 * Command 15: a tempo for a sequence in proportion to the song's own. */
    .global command_tempo_ratio
command_tempo_ratio:
    move.b (a0)+, d0
    move.b (a0)+, d1
    move.w (a0)+, d2
    jsr set_tempo_ratio(pc)
    or.w d0, d0
    rts
