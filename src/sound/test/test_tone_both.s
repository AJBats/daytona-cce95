/* test_tone_both: CCE's 28A6-28AB
 * A test tone, left and right. */
    .global test_tone_both
test_tone_both:
    move.b #0xe0, d2
    bra.s .L_28B6
