/* unused_midi_refuse: CCE's 322E-3263
 * Answers that an exclusive message was wrong. */
    .global unused_midi_refuse
unused_midi_refuse:
    lea unused_refuse_message(pc), a3
.L_3232:
    move.w (a3)+, d7
    move.w 0x1868(a6), d4
    lea 0x2000(a6), a2
.L_323C:
    move.b (a3)+, (a2,d4.w)
    addq.w #0x1, d4
    andi.w #0x3ff, d4
    dbra d7, .L_323C
    move.w d4, 0x1868(a6)
    rts
    .global unused_accept_message
unused_accept_message:
    .byte 0x00, 0x06, 0xF0, 0x43, 0x79, 0x00, 0x01, 0x02, 0xF7, 0x00
    .global unused_refuse_message
unused_refuse_message:
    .byte 0x00, 0x06, 0xF0, 0x43, 0x79, 0x00, 0x01, 0x03, 0xF7, 0x00
