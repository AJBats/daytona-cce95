/* unused_midi_3_second: CCE's 3032-303B
 * The second data byte of a message of three. */
    .global unused_midi_3_second
unused_midi_3_second:
    move.b d0, 0x3(a1)
    pea unused_midi_3_done(pc)
    bra.s .L_306A
