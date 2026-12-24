/* task_remove: CCE's 06013BB4-06013C17
 * Ends the task r4 and gives its record and blocks back. */
    .global task_remove
task_remove:
    stc.l gbr, @-r15
    mov.l .L_pool_06013C14, r0
    ldc r0, gbr
    stc gbr, r3
    mov.w @(12, r3), r0
    extu.b r0, r1
    add #0x1, r0
    mov.w r0, @(12, r3)
    shll2 r1
    mov.l .L_free_tasks_06013C0C, r0
    mov.l r4, @(r0, r1)
    mov.l @(8, r4), r1
    mov.l @(4, r4), r2
    mov.l @(0, r3), r0
    cmp/eq r4, r0
    bf .L_06013BD8
    bra .L_06013BDA
    mov.l r2, @(0, r3)
.L_06013BD8:
    mov.l r2, @(4, r1)
.L_06013BDA:
    mov.l @(4, r3), r0
    cmp/eq r4, r0
    bf .L_06013BE4
    bra .L_06013BE6
    mov.l r1, @(4, r3)
.L_06013BE4:
    mov.l r1, @(8, r2)
.L_06013BE6:
    mov.l @(0, r4), r2
    tst r2, r2
    bt .L_06013C08
    mov.w @(14, gbr), r0
    extu.w r0, r3
    extu.w r0, r1
    mov.l .L_free_blocks_06013C10, r0
    shll2 r3
    add r0, r3
.L_06013BF8:
    mov.l r2, @r3
    add #0x1, r1
    mov.l @(0, r2), r2
    tst r2, r2
    bf/s .L_06013BF8
    add #0x4, r3
    mov r1, r0
    mov.w r0, @(14, gbr)
.L_06013C08:
    rts
    ldc.l @r15+, gbr
    .balign 4
.L_free_tasks_06013C0C:
    .4byte free_tasks
.L_free_blocks_06013C10:
    .4byte free_blocks
.L_pool_06013C14:
    .4byte 0x060FFC00
