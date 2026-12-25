/* xband_vblank: CCE's 06007FBA-06007FE3
 * The modem library's work in VBlank. */
    .global xband_vblank
xband_vblank:
    mov.l .L_pool_06007FE0, r1
    mov.l @r1, r2
    jmp @r2
    nop
    .2byte 0xFFFF
    .balign 4
.L_pool_06007FC4:
    .4byte XBAND_END_CALL
.L_xband_error_06007FC8:
    .4byte xband_error
.L_xband_call_data_06007FCC:
    .4byte xband_call_data
.L_pool_06007FD0:
    .4byte SMPC_SF
.L_pool_06007FD4:
    .4byte SMPC_COMREG
.L_leave_game_06007FD8:
    .4byte leave_game
.L_link_error_06007FDC:
    .4byte link_error
.L_pool_06007FE0:
    .4byte XBAND_VBLANK
