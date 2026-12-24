/* command_engine: CCE's 1BC0-1C2D
 * Command 16: starts the engine sounds for one player (0) or two, with tone bank 0. */
    .global command_engine
command_engine:
    moveq #0, d0
    move.b (a0)+, d0
    bne.s .L_1BF6
    /* == Ultimate: tyre sounds. The number of layers less 1: 7 in CCE. == */
    moveq #5, d1
    move.w d1, 0x6ffe.w
    move.l a0, -(a7)
    moveq #0, d0
    bsr.w find_tone_bank
    bcs.s .L_1BF2
    movea.w #0x6ff0, a0
    movea.w #0x6f00, a1
    movea.w #0x6f80, a3
    move.w #0x300, d4
    move.l d2, 0x18(a3)
    movea.l 0x18(a1), a2
    bsr.w reset_engine
.L_1BF2:
    movea.l (a7)+, a0
    rts
.L_1BF6:
    moveq #3, d1
    move.w d1, 0x6ffe.w
    move.l a0, -(a7)
    moveq #0, d0
    bsr.w find_tone_bank
    bcs.s .L_1C2A
    movea.w #0x6ff0, a0
    movea.w #0x6f00, a1
    movea.w #0x6f80, a3
    move.w #0x300, d4
    bsr.s engine_bank
    movea.w #0x6ff4, a0
    movea.w #0x6f20, a1
    movea.w #0x6fa0, a3
    move.w #0x380, d4
    bsr.s engine_bank
.L_1C2A:
    movea.l (a7)+, a0
    rts
