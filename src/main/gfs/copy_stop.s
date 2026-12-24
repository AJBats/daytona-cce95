/* copy_stop: CCE's 0600D436-0600D4CF
 * Ends the file's copying, waiting for what runs. */
    .global copy_stop
copy_stop:
    mov.l r14, @-r15
    mov.l r13, @-r15
    mov r4, r13
    mov.w .L_wpool_0600D4BE, r0
    mov r13, r14
    mov.l r12, @-r15
    mov.l r11, @-r15
    mov.l r10, @-r15
    mov #0x0, r10
    mov.l .L_gfs_memory_0600D4C4, r12
    sts.l pr, @-r15
    mov.l .L_pool_0600D4C8, r11
    add #-0x8, r15
    mov.l r5, @(4, r15)
    mov.l @r12, r3
    mov.l r10, @(r0, r3)
    bra .L_0600D46E
    add #0x6C, r14
.L_0600D45A:
    mov r15, r5
    bsr copy_step
    mov r13, r4
    mov.l @r12, r3
    mov.w .L_wpool_0600D4BE, r0
    mov.l @(r0, r3), r2
    add #0x1, r2
    mov.l r2, @(r0, r3)
    cmp/gt r11, r2
    bt .L_0600D480
.L_0600D46E:
    mov.l @(52, r14), r4
    tst r4, r4
    bt .L_0600D480
    mov r4, r0
    cmp/eq #0x6, r0
    bt .L_0600D480
    mov r4, r0
    cmp/eq #0x7, r0
    bf .L_0600D45A
.L_0600D480:
    mov.l @(12, r14), r0
    tst r0, r0
    bt .L_0600D49C
    mov.l @(4, r15), r6
    mov.l @(12, r14), r5
    mov.l .L_gfs_drive_end_copy_0600D4CC, r3
    jsr @r3
    mov r13, r4
    mov.l @(12, r14), r2
    mov.l @(12, r2), r3
    mov.l @(28, r14), r1
    add r3, r1
    mov.l r1, @(28, r14)
    mov.l r10, @(12, r14)
.L_0600D49C:
    mov.l @(16, r14), r0
    tst r0, r0
    bt .L_0600D4AA
    mov.l @(16, r14), r5
    bsr copy_advance
    mov r14, r4
    mov.l r10, @(16, r14)
.L_0600D4AA:
    mov #0x6, r2
    mov.l r2, @(52, r14)
    add #0x8, r15
    lds.l @r15+, pr
    mov.l @r15+, r10
    mov.l @r15+, r11
    mov.l @r15+, r12
    mov.l @r15+, r13
    rts
    mov.l @r15+, r14
.L_wpool_0600D4BE:
    .2byte 0x00C8
    .balign 4
.L_divide_unsigned_0600D4C0:
    .4byte divide_unsigned
.L_gfs_memory_0600D4C4:
    .4byte gfs_memory
.L_pool_0600D4C8:
    .4byte 0x00600000
.L_gfs_drive_end_copy_0600D4CC:
    .4byte gfs_drive_end_copy
