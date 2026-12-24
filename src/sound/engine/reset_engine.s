/* reset_engine: CCE's 1C3C-1C63
 * Turns an engine's slots off and marks its layers as not set up. */
    .global reset_engine
reset_engine:
    sf 0x6ffc.w
    st 0x2(a3)
    move.w 0x6ffe.w, d7
.L_1C48:
    sf (a0)+
    move.b (a5,d4.w), d0
    andi.b #0x7, d0
    ori.b #0x10, d0
    move.b d0, (a5,d4.w)
    addi.w #0x20, d4
    dbra d7, .L_1C48
    rts
