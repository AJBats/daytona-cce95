/* step_engines: CCE's 18F0-1923
 * Every tick: player 1's engine sound (and our tyre sounds), and in a game for two (0x6FFE below 4) player 2's. Not Sega's
 * driver, the game's own. */
    .global step_engines
step_engines:
    movea.w #0x6f80, a3
    movea.w #0x6f00, a1
    movea.w #0x6ff0, a0
    move.w #0x300, d4
    /* == Ultimate: tyre sounds. It was step_engine. == */
    bsr.w step_engine_and_tyres
    move.w 0x6ffe.w, d0
    cmpi.w #0x4, d0
    bcc.s .L_1922
    movea.w #0x6fa0, a3
    movea.w #0x6f20, a1
    movea.w #0x6ff4, a0
    move.w #0x380, d4
    bsr.w step_engine
.L_1922:
    rts
