/* tasks_init: CCE's 06013AF4-06013B5B
 * Empties the list of tasks and fills the lists of free task records (32) and free blocks (256). */
    .global tasks_init
tasks_init:
    stc.l gbr, @-r15
    mov.l .L_pool_06013B58, r0
    ldc r0, gbr
    mov.l .L_task_count_and_size_06013B38, r2
    mov #0x0, r0
    mov.l r0, @(0, gbr)
    mov.l r0, @(4, gbr)
    mov.w @r2, r0
    mov.w r0, @(12, gbr)
    mov r0, r1
    mov.l .L_task_records_06013B3C, r2
    mov.l .L_task_size_06013B40, r3
    mov.l .L_free_tasks_06013B44, r0
    mov.w @r3, r3
.L_06013B10:
    mov.l r2, @r0
    add r3, r2
    dt r1
    bf/s .L_06013B10
    add #0x4, r0
    mov.l .L_block_count_and_size_06013B48, r0
    mov.w @r0, r0
    mov.w r0, @(14, gbr)
    mov r0, r1
    mov.l .L_block_memory_06013B4C, r2
    mov.l .L_block_size_06013B54, r3
    mov.l .L_free_blocks_06013B50, r0
    mov.w @r3, r3
.L_06013B2A:
    mov.l r2, @r0
    add r3, r2
    dt r1
    bf/s .L_06013B2A
    add #0x4, r0
    rts
    ldc.l @r15+, gbr
    .balign 4
.L_task_count_and_size_06013B38:
    .4byte task_count_and_size
.L_task_records_06013B3C:
    .4byte task_records
.L_task_size_06013B40:
    .4byte task_size
.L_free_tasks_06013B44:
    .4byte free_tasks
.L_block_count_and_size_06013B48:
    .4byte block_count_and_size
.L_block_memory_06013B4C:
    .4byte block_memory
.L_free_blocks_06013B50:
    .4byte free_blocks
.L_block_size_06013B54:
    .4byte block_size
.L_pool_06013B58:
    .4byte 0x060FFC00
