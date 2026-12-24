/* analyser_off: CCE's 51FC-5209
 * Clears the analyser's bit. */
    .global analyser_off
analyser_off:
    bsr.w sequence_memory
    bclr #0x7, 0x2(a4)
    or.w d0, d0
    rts
