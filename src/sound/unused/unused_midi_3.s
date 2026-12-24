/* unused_midi_3: CCE's 3028-3031
 * The first data byte of a message of three. */
    .global unused_midi_3
unused_midi_3:
    move.b d0, 0x2(a1)
    pea unused_midi_3_second(pc)
    bra.s .L_306A
