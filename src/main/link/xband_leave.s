/* xband_leave: CCE's 06007F80-06007FB3
 * Ends the modem's call with xband_error and leaves the game (leave_game). */
    .global xband_leave
xband_leave:
    sts.l pr, @-r15
    mov.l .L_pool_06007FC4, r2
    mov.l .L_xband_error_06007FC8, r1
    mov.l @r2, r3
    mov.l .L_xband_call_data_06007FCC, r4
    jsr @r3
    mov.w @r1, r5
    mov #0x1, r4
    mov.l .L_pool_06007FD0, r5
.L_06007F92:
    mov.b @r5, r2
    extu.b r2, r2
    and r4, r2
    cmp/eq r4, r2
    bt .L_06007F92
    mov.b r4, @r5
    mov #0x19, r2
    mov.l .L_pool_06007FD4, r3
    mov.b r2, @r3
.L_06007FA4:
    mov.b @r5, r0
    extu.b r0, r0
    tst r4, r0
    bf .L_06007FA4
    mov.l .L_leave_game_06007FD8, r3
    mov #0x0, r4
    jmp @r3
    lds.l @r15+, pr
