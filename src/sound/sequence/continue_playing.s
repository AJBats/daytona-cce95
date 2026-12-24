/* continue_playing: CCE's 54A0-54A7
 * Paused to playing. */
    .global continue_playing
continue_playing:
    move.b #0x1, 0x2(a6)
    bra.s .L_54AE
