/* FUN_0602A0F0: CCE's 0602A0F0-0602A18F
 * Nothing in the program leads here. */
    .global FUN_0602A0F0
FUN_0602A0F0:
    mov.l r14, @-r15
    mov #0x0, r4
    mov.l r13, @-r15
    mov.l r12, @-r15
    mov.l r11, @-r15
    mov.l r10, @-r15
    mov.l r9, @-r15
    mov r4, r9
    mov.l .L_save_files_0602A1C4, r10
    mov.l r8, @-r15
    sts.l pr, @-r15
    mov r4, r8
    add #-0x4, r15
    mov.b r4, @r15
    mov.l .L_save_devices_0602A1C0, r4
    mov r4, r12
    mov r4, r11
    bra .L_0602A150
    mov #0x1, r14
.L_0602A116:
    mov r11, r13
    mov.w @(2, r11), r0
    mov r0, r5
    mov.w @r13, r4
    mov.l .L_backup_select_partition_0602A1B4, r3
    jsr @r3
    extu.w r4, r4
    mov.l .L_save_file_name_0602A1C8, r2
    mov r10, r7
    mov.w @r13, r4
    mov #0x4, r6
    mov.l .L_backup_dir_0602A1CC, r3
    mov.l @r2, r5
    jsr @r3
    extu.w r4, r4
    tst r0, r0
    bt/s .L_0602A13C
    mov.l r0, @(32, r13)
    mov.b r14, @r15
.L_0602A13C:
    mov #0x1C, r0
    mov.b @(r0, r12), r1
    tst r1, r1
    bt/s .L_0602A148
    add #0x1, r9
    mov r14, r8
.L_0602A148:
    mov.w .L_wpool_0602A1B0, r3
    add #0x24, r11
    add #0x24, r12
    add r3, r10
.L_0602A150:
    mov.l .L_save_file_count_0602A1D0, r1
    extu.w r9, r2
    mov.w @r1, r3
    extu.w r3, r3
    cmp/ge r3, r2
    bf .L_0602A116
    mov.b @r15, r0
    tst r0, r0
    bt .L_0602A170
    extu.b r8, r8
    tst r8, r8
    bt .L_0602A16C
    bra .L_0602A17C
    mov #0x0, r0
.L_0602A16C:
    bra .L_0602A17C
    mov #0x1, r0
.L_0602A170:
    extu.b r8, r8
    tst r8, r8
    bt .L_0602A17A
    bra .L_0602A17C
    mov #0x0, r0
.L_0602A17A:
    mov #0x2, r0
.L_0602A17C:
    add #0x4, r15
    lds.l @r15+, pr
    mov.l @r15+, r8
    mov.l @r15+, r9
    mov.l @r15+, r10
    mov.l @r15+, r11
    mov.l @r15+, r12
    mov.l @r15+, r13
    rts
    mov.l @r15+, r14
