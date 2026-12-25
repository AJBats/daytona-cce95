/* list_save_devices: CCE's 06036D52-06036E1B
 * Lists the partitions of the backup devices (up to 9) and whether each has 0FC1h bytes free. */
    .global list_save_devices
list_save_devices:
    mov.l r14, @-r15
    mov.l r13, @-r15
    mov.l r12, @-r15
    mov.l r11, @-r15
    mov #0x0, r12
    mov.l r10, @-r15
    mov r12, r13
    mov.l r9, @-r15
    mov.l r8, @-r15
    sts.l pr, @-r15
    mov.l .L_save_devices_06036E14, r8
    bra .L_06036DDC
    mov r12, r11
.L_06036D6C:
    mov.l .L_save_device_parts_06036E04, r3
    extu.w r11, r4
    shll2 r4
    add r3, r4
    mov.w @r4, r0
    tst r0, r0
    bt .L_06036DDA
    mov r12, r10
    mov.w @(2, r4), r0
    mov r11, r14
    mov r0, r9
    mov r11, r2
    shll2 r14
    shll r14
    add r2, r14
    shll2 r14
    exts.w r14, r14
    bra .L_06036DD4
    add r8, r14
.L_06036D92:
    mov r13, r4
    mov r13, r3
    shll2 r4
    shll r4
    add r3, r4
    shll2 r4
    exts.w r4, r4
    add r8, r4
    mov r10, r0
    mov.w r11, @r4
    mov.w r0, @(2, r4)
    bsr save_device_status
    mov r13, r4
    cmp/eq #0x2, r0
    bf .L_06036DB2
    mov.l r12, @(20, r14)
.L_06036DB2:
    mov.w .L_wpool_06036DFA, r3
    mov.l @(16, r14), r2
    cmp/hs r3, r2
    bt/s .L_06036DC2
    add #-0x1, r9
    mov #0x1C, r0
    bra .L_06036DC8
    mov.b r12, @(r0, r14)
.L_06036DC2:
    mov #0x1, r1
    mov #0x1C, r0
    mov.b r1, @(r0, r14)
.L_06036DC8:
    add #0x1, r13
    extu.w r13, r3
    mov #0x9, r2
    cmp/ge r2, r3
    bt/s .L_06036DE4
    add #0x1, r10
.L_06036DD4:
    extu.w r9, r0
    tst r0, r0
    bf .L_06036D92
.L_06036DDA:
    add #0x1, r11
.L_06036DDC:
    extu.w r11, r3
    mov #0x3, r2
    cmp/ge r2, r3
    bf .L_06036D6C
.L_06036DE4:
    mov.l .L_save_file_count_06036E18, r1
    mov.w r13, @r1
    lds.l @r15+, pr
    mov.l @r15+, r8
    mov.l @r15+, r9
    mov.l @r15+, r10
    mov.l @r15+, r11
    mov.l @r15+, r12
    mov.l @r15+, r13
    rts
    mov.l @r15+, r14
.L_wpool_06036DFA:
    .2byte 0x0FC1
    .balign 4
.L_pool_06036DFC:
    .4byte SMPC_SF
.L_pool_06036E00:
    .4byte SMPC_COMREG
.L_save_device_parts_06036E04:
    .4byte save_device_parts
.L_backup_work_06036E08:
    .4byte backup_work
.L_pool_06036E0C:
    .4byte BACKUP_LIBRARY
.L_backup_init_06036E10:
    .4byte backup_init
.L_save_devices_06036E14:
    .4byte save_devices
.L_save_file_count_06036E18:
    .4byte save_file_count
