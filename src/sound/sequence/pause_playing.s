/* pause_playing: CCE's 5458-545F
 * Playing to paused. */
    .global pause_playing
pause_playing:
    move.b #0x3, 0x2(a6)
    bra.s .L_5466
