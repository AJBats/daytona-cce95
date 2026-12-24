/* write_direct_level: ours
 * Writes the high byte of d0, a slot's level and pan. CCE wrote the word, and its low byte is the CD's level and pan on
 * slots 16 and 17, which our sounds for two players use: the music stopped. */
    .global write_direct_level
write_direct_level:
    /* == Ultimate: tyre sounds == */
    move.w d0, -(a7)
    move.b (a7)+, 0x16(a5,d4.w)
    rts
