/* test_tone_left: CCE's 28AC-28B1
 * A test tone on one side. */
    .global test_tone_left
test_tone_left:
    move.b #0xff, d2
    bra.s .L_28B6
