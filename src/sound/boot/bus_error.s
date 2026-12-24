/* bus_error: CCE's 1FC2-1FCB
 * Notes error 6 and starts over. */
    .global bus_error
bus_error:
    bset #0x6, 0x420.w
    jmp start(pc)
