/* tasks_run: CCE's 06013C78-06013C9F
 * Calls every task, r4 = its record. The main loop calls it every frame. */
    .global tasks_run
tasks_run:
    stc.l gbr, @-r15
    mov.l .L_pool_06013C9C, r0
    ldc r0, gbr
    mov.l @(0, gbr), r0
    tst r0, r0
    bt .L_06013C98
    sts.l pr, @-r15
.L_06013C86:
    mov.l r0, @(8, gbr)
    mov.l @(12, r0), r1
    jsr @r1
    mov r0, r4
    mov.l @(8, gbr), r0
    mov.l @(4, r0), r0
    tst r0, r0
    bf .L_06013C86
    lds.l @r15+, pr
.L_06013C98:
    rts
    ldc.l @r15+, gbr
    .balign 4
.L_pool_06013C9C:
    .4byte 0x060FFC00
