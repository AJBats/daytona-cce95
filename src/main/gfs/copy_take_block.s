/* copy_take_block: CCE's 0600D68A-0600D705
 * Takes a block of the file from the drive. */
    .global copy_take_block
copy_take_block:
    mov.l r14, @-r15
    mov.l r13, @-r15
    mov r4, r14
    sts.l pr, @-r15
    add #0x6C, r14
    add #-0x4, r15
    mov.l r4, @r15
    mov.l @(28, r14), r3
    mov.l @(24, r14), r4
    mov.l @(20, r14), r5
    sub r3, r4
    cmp/ge r5, r4
    bt/s .L_0600D6B0
    mov #0x1, r2
    bra .L_0600D6B2
    mov r4, r13
    .2byte 0xFFFF
    .balign 4
.L_gfs_drive_end_copy_0600D6AC:
    .4byte gfs_drive_end_copy
.L_0600D6B0:
    mov r5, r13
.L_0600D6B2:
    mov.l @(44, r14), r3
    cmp/gt r2, r3
    bf .L_0600D6E2
    mov.l @(12, r14), r0
    tst r0, r0
    bt .L_0600D6CE
    mov.l @(12, r14), r1
    mov.l @(32, r14), r3
    mov.l @(8, r1), r1
    sub r3, r1
    mov.l .L_divide_hardware_0600D794, r3
    jsr @r3
    mov.l @(44, r14), r0
    mov r0, r13
.L_0600D6CE:
    bsr copy_room_left
    mov r14, r4
    mov r0, r1
    mov.l .L_divide_hardware_0600D794, r3
    jsr @r3
    mov.l @(44, r14), r0
    mov r0, r4
    cmp/ge r4, r13
    bf .L_0600D6E2
    mov r4, r13
.L_0600D6E2:
    mov.l @(12, r14), r0
    tst r0, r0
    bf .L_0600D6FC
    mov.l @r15, r4
    mov.l .L_gfs_drive_get_block_0600D798, r3
    jsr @r3
    mov r13, r5
    mov r0, r1
    tst r1, r1
    bt/s .L_0600D6FC
    mov.l r0, @(12, r14)
    mov #0x0, r3
    mov.l r3, @(32, r14)
.L_0600D6FC:
    add #0x4, r15
    lds.l @r15+, pr
    mov.l @r15+, r13
    rts
    mov.l @r15+, r14
