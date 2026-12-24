/* unused_task_insert: CCE's 06013C38-06013C77
 * Adds a task before another. CCE's own bug: it returns without taking gbr off the stack. */
    .global unused_task_insert
unused_task_insert:
    stc.l gbr, @-r15
    mov.l .L_pool_06013C74, r0
    ldc r0, gbr
    mov.w @(12, gbr), r0
    tst r0, r0
    bt .L_06013C6A
    add #-0x1, r0
    mov.w r0, @(12, gbr)
    mov r0, r2
    mov.l .L_free_tasks_06013C70, r0
    shll2 r2
    mov.l @(r0, r2), r0
    mov.l @(4, r4), r2
    mov.l r4, @(8, r0)
    tst r2, r2
    bf/s .L_06013C5E
    mov #0x0, r1
    bra .L_06013C60
    mov.l r0, @(4, gbr)
.L_06013C5E:
    mov.l r0, @(8, r2)
.L_06013C60:
    mov.l r0, @(4, r4)
    mov.l r2, @(4, r0)
    mov.l r1, @(0, r0)
    rts
    mov.l r5, @(12, r0)
.L_06013C6A:
    rts
    ldc.l @r15+, gbr
    nop
    .balign 4
.L_free_tasks_06013C70:
    .4byte free_tasks
.L_pool_06013C74:
    .4byte 0x060FFC00
