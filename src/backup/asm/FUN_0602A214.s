/* FUN_0602A214: CCE's 0602A214-0602A29F
 * Nothing in the program leads here. */
    .global FUN_0602A214
FUN_0602A214:
    mov.l r14, @-r15
    mov r4, r0
    mov.l .L_save_file_name_0602A288, r3
    sts.l pr, @-r15
    mov.l .L_copy_name_0602A28C, r2
    add #-0x18, r15
    mov.w r0, @(4, r15)
    mov r15, r14
    mov r5, r0
    add #0xC, r14
    mov.w r0, @(8, r15)
    mov.l r6, @r15
    mov.l @r3, r5
    jsr @r2
    mov r14, r4
    mov #0x5F, r0
    mov.l .L_pool_0602A290, r3
    mov #0xA, r5
    mov.b r0, @(8, r14)
    mov.w @(8, r15), r0
    mov r0, r4
    extu.w r4, r4
    mov r4, r1
    jsr @r3
    mov r5, r0
    add #0x30, r0
    mov.l .L_unused_divide_long_0602A294, r2
    mov r4, r1
    mov.b r0, @(9, r14)
    jsr @r2
    mov r5, r0
    add #0x30, r0
    mov.b r0, @(10, r14)
    mov r14, r5
    mov #0x0, r0
    mov.b r0, @(11, r14)
    mov.l @r15, r6
    mov.w @(4, r15), r0
    mov r0, r3
    shll2 r0
    shll r0
    add r3, r0
    mov.l .L_backup_read_0602A29C, r3
    shll2 r0
    exts.w r0, r4
    mov.l .L_save_devices_0602A298, r0
    mov.w @(r0, r4), r4
    jsr @r3
    extu.w r4, r4
    add #0x18, r15
    lds.l @r15+, pr
    rts
    mov.l @r15+, r14
    .2byte 0xFFFF
    .balign 4
.L_backup_dir_0602A280:
    .4byte backup_dir
.L_save_file_count_0602A284:
    .4byte save_file_count
.L_save_file_name_0602A288:
    .4byte save_file_name
.L_copy_name_0602A28C:
    .4byte copy_name
.L_pool_0602A290:
    .4byte main_divide_long
.L_unused_divide_long_0602A294:
    .4byte unused_divide_long
.L_save_devices_0602A298:
    .4byte save_devices
.L_backup_read_0602A29C:
    .4byte backup_read
