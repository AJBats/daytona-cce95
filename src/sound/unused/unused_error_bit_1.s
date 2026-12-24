/* unused_error_bit_1: CCE's 33CE-33D5
 * Sets a bit of 0x416. */
    .global unused_error_bit_1
unused_error_bit_1:
    bset #0x1, 0x416.w
    rts
