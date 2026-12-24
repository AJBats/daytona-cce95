/* queue_active_sensing: CCE's 11AA-11D1
 * Every so many ticks (0x183C past a6) puts FE in the MIDI output buffer, active sensing. */
    .global queue_active_sensing
queue_active_sensing:
    move.w 0x183c(a6), d0
    bpl.w .L_11D0
    move.w #0x0, 0x183c(a6)
    move.w 0x1868(a6), d0
    lea 0x2000(a6), a2
    move.b #0xfe, (a2,d0.w)
    addq.w #0x1, d0
    andi.w #0x3ff, d0
    move.w d0, 0x1868(a6)
.L_11D0:
    rts
