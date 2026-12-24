/* command_effect_return: CCE's 2660-267D
 * Command 88: one effect return's level and pan. */
    .global command_effect_return
command_effect_return:
    clr.w d0
    move.b (a0)+, d0
    cmpi.w #0x12, d0
    bcc.w .L_267C
    move.b (a0), d1
    lea 0x187e(a6), a1
    move.b d1, (a1,d0.w)
    lsl.w #0x5, d0
    move.b d1, 0x17(a5,d0.w)
.L_267C:
    rts
