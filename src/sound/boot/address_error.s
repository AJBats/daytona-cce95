/* address_error: CCE's 1FCC-1FD5
 * Notes error 4 and starts over. */
    .global address_error
address_error:
    bset #0x4, 0x420.w
    jmp start(pc)
