/* unused_midi_2: CCE's 3050-3059
 * The data byte of a message of two. */
    .global unused_midi_2
unused_midi_2:
    move.b d0, 0x2(a1)
    pea unused_midi_2_done(pc)
    bra.s .L_306A
