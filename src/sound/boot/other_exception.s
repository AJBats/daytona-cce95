/* other_exception: CCE's 1FE6-1FEF
 * Any other exception: notes error 5 and starts over. */
    .global other_exception
other_exception:
    bset #0x5, 0x420.w
    jmp start(pc)
