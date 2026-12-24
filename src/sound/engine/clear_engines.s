/* clear_engines: CCE's 1C64-1CAF
 * Clears the engine's memory at 0x6F00 and points both engines to their tables at 0x7F000. */
    .global clear_engines
clear_engines:
    moveq #0, d0
    movea.w #0x6f00, a0
    moveq #7, d7
.L_1C6C:
    move.l d0, (a0)+
    move.l d0, (a0)+
    move.l d0, (a0)+
    move.l d0, (a0)+
    move.l d0, (a0)+
    move.l d0, (a0)+
    move.l d0, (a0)+
    move.l d0, (a0)+
    dbra d7, .L_1C6C
    /* == Ultimate: tyre sounds. 7 in CCE. == */
    move.w #0x5, 0x6ffe.w
    movea.w #0x6f00, a0
    move.l #0x7f000, 0x18(a0)
    move.l #0x800, 0x1c(a0)
    movea.w #0x6f20, a0
    move.l #0x7f000, 0x18(a0)
    move.l #0x800, 0x1c(a0)
    rts
