/* task_add: CCE's 06013B78-06013BB3
 * Adds a task that calls r4 every frame. r0 = its record of 80h bytes, or 0. */
    .global task_add
task_add:
    stc.l gbr, @-r15
    mov.l .L_pool_06013BB0, r0
    ldc r0, gbr
    sts.l pr, @-r15
    bsr task_take_record
    nop
    lds.l @r15+, pr
    tst r0, r0
    bt .L_06013BA8
    stc gbr, r3
    mov.l @(0, r3), r1
    tst r1, r1
    bf .L_06013B94
    mov.l r0, @(0, r3)
.L_06013B94:
    mov.l @(4, r3), r1
    mov.l r0, @(4, r3)
    mov #0x0, r2
    mov.l r2, @(4, r0)
    mov.l r2, @(0, r0)
    mov.l r1, @(8, r0)
    tst r1, r1
    bt/s .L_06013BA8
    mov.l r4, @(12, r0)
    mov.l r0, @(4, r1)
.L_06013BA8:
    rts
    ldc.l @r15+, gbr
    .balign 4
.L_free_tasks_06013BAC:
    .4byte free_tasks
.L_pool_06013BB0:
    .4byte 0x060FFC00
