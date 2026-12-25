/* FUN_0602A190: CCE's 0602A190-0602A213
 * Nothing in the program leads here. */
    .global FUN_0602A190
FUN_0602A190:
    mov.l r14, @-r15
    mov.l r13, @-r15
    mov.l r12, @-r15
    mov.l r11, @-r15
    mov.l r10, @-r15
    mov.l r9, @-r15
    mov.l r8, @-r15
    sts.l pr, @-r15
    mov.l .L_save_files_0602A1C4, r13
    mov.l .L_save_devices_0602A1C0, r12
    mov.l .L_save_file_name_0602A1C8, r8
    mov.l .L_backup_select_partition_0602A1B4, r9
    mov.w .L_wpool_0602A1B0, r10
    bra .L_0602A1F6
    mov #0x0, r11
.L_wpool_0602A1AE:
    .2byte 0x0FC1
.L_wpool_0602A1B0:
    .2byte 0x0090
    .2byte 0xFFFF
    .balign 4
.L_backup_select_partition_0602A1B4:
    .4byte backup_select_partition
.L_save_device_status_of_0602A1B8:
    .4byte save_device_status_of
.L_backup_status_0602A1BC:
    .4byte backup_status
.L_save_devices_0602A1C0:
    .4byte save_devices
.L_save_files_0602A1C4:
    .4byte save_files
.L_save_file_name_0602A1C8:
    .4byte save_file_name
.L_backup_dir_0602A1CC:
    .4byte backup_dir
.L_save_file_count_0602A1D0:
    .4byte save_file_count
.L_0602A1D4:
    mov.w @(2, r12), r0
    mov r12, r14
    mov.w @r14, r4
    mov r0, r5
    jsr @r9
    extu.w r4, r4
    mov.l @r8, r5
    mov r13, r7
    mov.w @r14, r4
    mov #0x4, r6
    mov.l .L_backup_dir_0602A280, r3
    jsr @r3
    extu.w r4, r4
    add #0x1, r11
    mov.l r0, @(32, r14)
    add r10, r13
    add #0x24, r12
.L_0602A1F6:
    extu.w r11, r2
    mov.l .L_save_file_count_0602A284, r1
    mov.w @r1, r3
    extu.w r3, r3
    cmp/ge r3, r2
    bf .L_0602A1D4
    lds.l @r15+, pr
    mov.l @r15+, r8
    mov.l @r15+, r9
    mov.l @r15+, r10
    mov.l @r15+, r11
    mov.l @r15+, r12
    mov.l @r15+, r13
    rts
    mov.l @r15+, r14
