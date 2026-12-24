/* xband_exit: CCE's 06007FEE-06008025
 * Shuts the modem library down and leaves the game (leave_game). next_program uses it. */
    .global xband_exit
xband_exit:
    sts.l pr, @-r15
    mov.l .L_pool_06008068, r2
    mov.l @r2, r3
    jsr @r3
    nop
    mov.l .L_pool_0600806C, r0
    mov.l @r0, r1
    jsr @r1
    nop
    mov.l .L_pool_06008070, r5
    mov #0x1, r4
.L_06008004:
    mov.b @r5, r2
    extu.b r2, r2
    and r4, r2
    cmp/eq r4, r2
    bt .L_06008004
    mov #0x19, r2
    mov.l .L_pool_06008074, r3
    mov.b r4, @r5
    mov.b r2, @r3
.L_06008016:
    mov.b @r5, r0
    extu.b r0, r0
    tst r4, r0
    bf .L_06008016
    mov #0x0, r4
    mov.l .L_leave_game_06008078, r3
    jmp @r3
    lds.l @r15+, pr
