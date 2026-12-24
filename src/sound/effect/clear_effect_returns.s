/* clear_effect_returns: CCE's 4436-4459
 * All effect returns to none. */
    .global clear_effect_returns
clear_effect_returns:
    lea 0x17(a5), a1
    moveq #15, d7
    moveq #0, d0
.L_443E:
    move.b d0, (a1)
    lea 0x20(a1), a1
    dbra d7, .L_443E
    move.l d0, 0x187e(a6)
    move.l d0, 0x1882(a6)
    move.l d0, 0x1886(a6)
    move.l d0, 0x188a(a6)
    rts
