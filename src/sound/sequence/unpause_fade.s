/* unpause_fade: CCE's 2B3A-2B55
 * Lets a sequence's fade go on. */
    .global unpause_fade
unpause_fade:
    movem.l d0/a1, -(a7)
    movea.l #0x9900, a1
    lsl.w #0x5, d0
    adda.w d0, a1
    adda.w d0, a1
    adda.w d0, a1
    sf 0x4c(a1)
    movem.l (a7)+, d0/a1
    rts
