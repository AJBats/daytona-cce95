/* command_tempo_mode: CCE's 29A0-29AB
 * Command 14: gives a sequence the byte d1 at 0x21. The byte decides if tempo events in the song
 * count. */
    .global command_tempo_mode
command_tempo_mode:
    move.b (a0)+, d0
    move.b (a0)+, d1
    jsr set_tempo_mode(pc)
    or.w d0, d0
    rts
