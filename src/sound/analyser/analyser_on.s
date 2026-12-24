/* analyser_on: CCE's 51EE-51FB
 * Sets the analyser's bit. */
    .global analyser_on
analyser_on:
    bsr.w sequence_memory
    bset #0x7, 0x2(a4)
    or.w d0, d0
    rts
