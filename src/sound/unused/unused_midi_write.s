/* unused_midi_write: CCE's 3208-322D
 * Exclusive message: writes to sound memory. */
    .global unused_midi_write
unused_midi_write:
    bsr.w unused_two_nibbles
    bsr.w unused_six_nibbles
    bcs.w unused_midi_refuse
.L_3214:
    move.b (a0)+, d0
    move.b (a0)+, d1
    lsl.b #0x4, d0
    andi.b #0xf, d1
    or.b d1, d0
    move.b d0, (a1)+
    dbra d7, .L_3214
    lea unused_accept_message(pc), a3
    bra.w .L_3232
