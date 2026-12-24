/* unused_error_bit_0: CCE's 1FD6-1FDD
 * Sets a bit of 0x417. */
    .global unused_error_bit_0
unused_error_bit_0:
    bset #0x0, 0x417.w
    rts
