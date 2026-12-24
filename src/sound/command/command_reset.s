/* command_reset: CCE's 21E0-2223
 * Command D: everything off, as at the start. */
    .global command_reset
command_reset:
    move.w sr, -(a7)
    move.w #0x2700, sr
    bsr.w fade_out
    lea 0x7000.w, a6
    move.w 0x183a(a6), d1
    move.w 0x1838(a6), d2
    movem.l d1-d2, -(a7)
    jsr set_up_chip(pc)
    jsr clear_memory(pc)
    moveq #0, d0
    lea 0x780.w, a0
    move.l d0, (a0)+
    move.l d0, (a0)+
    move.l d0, (a0)+
    move.l d0, (a0)+
    movem.l (a7)+, d1-d2
    move.w d1, 0x183a(a6)
    move.w d2, 0x1838(a6)
    bsr.w fade_in
    move.w (a7)+, sr
    rts
