/* unused_midi_3_done: CCE's 303C-304F
 * Has all of a message of three. */
    .global unused_midi_3_done
unused_midi_3_done:
    move.b 0x2(a1), d1
    move.b 0x3(a1), d2
    move.b d0, d3
    bsr.w queue_message
    pea unused_midi_3_second(pc)
    bra.s .L_306A
