/* unused_midi_2_done: CCE's 305A-306F
 * Has all of a message of two. */
    .global unused_midi_2_done
unused_midi_2_done:
    move.b 0x2(a1), d1
    move.b d0, d2
    moveq #0, d3
    bsr.w queue_message
    pea unused_midi_2_done(pc)
.L_306A:
    move.l (a7)+, 0xc(a1)
    rts
