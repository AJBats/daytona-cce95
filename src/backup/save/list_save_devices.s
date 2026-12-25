/* list_save_devices: CCE's 06029FF6-0602A0BF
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
    mov.l .L_save_devices_0602A0B8, r8
    bra .L_0602A080
    mov r12, r11
.L_0602A010:
    mov.l .L_save_device_parts_0602A0A8, r3
    extu.w r11, r4
    shll2 r4
    add r3, r4
    mov.w @r4, r0
    tst r0, r0
    bt .L_0602A07E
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
    bra .L_0602A078
    add r8, r14
.L_0602A036:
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
    bf .L_0602A056
    mov.l r12, @(20, r14)
.L_0602A056:
    mov.w .L_wpool_0602A09E, r3
    mov.l @(16, r14), r2
    cmp/hs r3, r2
    bt/s .L_0602A066
    add #-0x1, r9
    mov #0x1C, r0
    bra .L_0602A06C
    mov.b r12, @(r0, r14)
.L_0602A066:
    mov #0x1, r1
    mov #0x1C, r0
    mov.b r1, @(r0, r14)
.L_0602A06C:
    add #0x1, r13
    extu.w r13, r3
    mov #0x9, r2
    cmp/ge r2, r3
    bt/s .L_0602A088
    add #0x1, r10
.L_0602A078:
    extu.w r9, r0
    tst r0, r0
    bf .L_0602A036
.L_0602A07E:
    add #0x1, r11
.L_0602A080:
    extu.w r11, r3
    mov #0x3, r2
    cmp/ge r2, r3
    bf .L_0602A010
.L_0602A088:
    mov.l .L_save_file_count_0602A0BC, r1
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
.L_wpool_0602A09E:
    .2byte 0x0FC1
    .balign 4
.L_pool_0602A0A0:
    .4byte SMPC_SF
.L_pool_0602A0A4:
    .4byte SMPC_COMREG
.L_save_device_parts_0602A0A8:
    .4byte save_device_parts
.L_backup_work_0602A0AC:
    .4byte backup_work
.L_pool_0602A0B0:
    .4byte BACKUP_LIBRARY
.L_backup_init_0602A0B4:
    .4byte backup_init
.L_save_devices_0602A0B8:
    .4byte save_devices
.L_save_file_count_0602A0BC:
    .4byte save_file_count
