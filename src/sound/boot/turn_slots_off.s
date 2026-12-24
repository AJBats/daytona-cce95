/* turn_slots_off: CCE's 43D6-43E7
 * All slots off. */
    .global turn_slots_off
turn_slots_off:
    movea.l a5, a0
    moveq #16, d0
.L_43DA:
    moveq #31, d7
.L_43DC:
    move.b d0, (a0)
    lea 0x20(a0), a0
    dbra d7, .L_43DC
    rts
