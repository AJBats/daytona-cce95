/* tasks_init: CCE's 06013AF4-06013B5B
 * Empties the list of tasks and fills the lists of free task records (32) and free blocks (256). */
    .global tasks_init
tasks_init:
    stc.l gbr, @-r15
    mov.l .L_pool_06013B58, r0
    ldc r0, gbr
    mov.l .L_DAT_06013D20_06013B38, r2
    mov #0x0, r0
    mov.l r0, @(0, gbr)
    mov.l r0, @(4, gbr)
    mov.w @r2, r0
    mov.w r0, @(12, gbr)
    mov r0, r1
    mov.l .L_DAT_060141A8_06013B3C, r2
    mov.l .L_DAT_06013D22_06013B40, r3
    mov.l .L_free_tasks_06013B44, r0
    mov.w @r3, r3
.L_06013B10:
    mov.l r2, @r0
    add r3, r2
    dt r1
    bf/s .L_06013B10
    add #0x4, r0
    mov.l .L_DAT_06013D24_06013B48, r0
    mov.w @r0, r0
    mov.w r0, @(14, gbr)
    mov r0, r1
    mov.l .L_DAT_060151A8_06013B4C, r2
    mov.l .L_DAT_06013D26_06013B54, r3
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
.L_DAT_06013D20_06013B38:
    .4byte DAT_06013D20
.L_DAT_060141A8_06013B3C:
    .4byte DAT_060141A8
.L_DAT_06013D22_06013B40:
    .4byte DAT_06013D22
.L_free_tasks_06013B44:
    .4byte free_tasks
.L_DAT_06013D24_06013B48:
    .4byte DAT_06013D24
.L_DAT_060151A8_06013B4C:
    .4byte DAT_060151A8
.L_free_blocks_06013B50:
    .4byte free_blocks
.L_DAT_06013D26_06013B54:
    .4byte DAT_06013D26
.L_pool_06013B58:
    .4byte 0x060FFC00
