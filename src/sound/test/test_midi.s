/* test_midi: CCE's 2846-287B
 * Sends two bytes from MIDI out to MIDI in. */
    .global test_midi
test_midi:
    lea 0x100000.l, a5
    move.w #0x7fff, d3
    move.b 0x405(a5), d0
    move.b 0x405(a5), d0
    move.b 0x405(a5), d0
    move.b 0x405(a5), d0
    move.b #0x55, d0
    jsr test_midi_byte(pc)
    bcs.s .L_2876
    move.b #0xaa, d0
    jsr test_midi_byte(pc)
    bcs.s .L_2876
    addq.w #0x1, d3
.L_2876:
    move.w d3, 0x418.w
    rts
