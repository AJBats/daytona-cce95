/* FUN_06036F70: CCE's 06036F70-06036FFB
 * Nothing in the program leads here. */
    .global FUN_06036F70
FUN_06036F70:
    mov.l r14, @-r15
    mov r4, r0
    mov.l .L_save_file_name_06036FE4, r3
    sts.l pr, @-r15
    mov.l .L_copy_name_06036FE8, r2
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
    mov.l .L_pool_06036FEC, r3
    mov #0xA, r5
    mov.b r0, @(8, r14)
    mov.w @(8, r15), r0
    mov r0, r4
    extu.w r4, r4
    mov r4, r1
    jsr @r3
    mov r5, r0
    add #0x30, r0
    mov.l .L_divide_long_06036FF0, r2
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
    mov.l .L_backup_read_06036FF8, r3
    shll2 r0
    exts.w r0, r4
    mov.l .L_save_devices_06036FF4, r0
    mov.w @(r0, r4), r4
    jsr @r3
    extu.w r4, r4
    add #0x18, r15
    lds.l @r15+, pr
    rts
    mov.l @r15+, r14
    .2byte 0xFFFF
    .balign 4
.L_backup_dir_06036FDC:
    .4byte backup_dir
.L_save_file_count_06036FE0:
    .4byte save_file_count
.L_save_file_name_06036FE4:
    .4byte save_file_name
.L_copy_name_06036FE8:
    .4byte copy_name
.L_pool_06036FEC:
    .4byte main_divide_long
.L_divide_long_06036FF0:
    .4byte divide_long
.L_save_devices_06036FF4:
    .4byte save_devices
.L_backup_read_06036FF8:
    .4byte backup_read
