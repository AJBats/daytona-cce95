/* queue_f4: CCE's 11D2-1201
 * Puts F4 in the MIDI output buffer when the main loop went round just once since the last time. What
 * reads it isn't here. */
    .global queue_f4
queue_f4:
    move.w 0x1844(a6), d0
    subq.w #0x1, d0
    bne.w .L_11FA
    clr.w d1
    move.w 0x1868(a6), d1
    andi.w #0x3ff, d1
    lea 0x2000(a6), a2
    move.b #0xf4, (a2,d1.w)
    addq.w #0x1, d1
    andi.w #0x3ff, d1
    move.w d1, 0x1868(a6)
.L_11FA:
    move.w #0x0, 0x1844(a6)
    rts
