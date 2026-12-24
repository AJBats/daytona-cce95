/* silence_slots: CCE's 43CC-43D5
 * The level of all slots to none. */
    .global silence_slots
silence_slots:
    lea 0xd(a5), a0
    move.b #0xff, d0
    bra.s .L_43DA
