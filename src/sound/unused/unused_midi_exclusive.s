/* unused_midi_exclusive: CCE's 3142-315F
 * Starts an exclusive message. */
    .global unused_midi_exclusive
unused_midi_exclusive:
    move.b #0x1, 0x183e(a6)
    rts
.L_314A:
    clr.w d1
    move.b 0x183e(a6), d1
    movea.l #0x9400, a0
    move.b d0, (a0,d1.w)
    addq.b #0x1, 0x183e(a6)
    rts
