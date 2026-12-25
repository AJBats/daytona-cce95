/* save_device_status: CCE's 0602A0C0-0602A0EF
 * Asks the free space of listed partition r4. */
    .global save_device_status
save_device_status:
    sts.l pr, @-r15
    add #-0x8, r15
    mov.l .L_backup_select_partition_0602A1B4, r3
    mov.w r4, @r15
    mov.w @r15, r4
    extu.w r4, r4
    mov.l r4, @(4, r15)
    jsr @r3
    mov #0x0, r5
    mov.w @r15, r6
    mov.w .L_wpool_0602A1AE, r5
    mov r6, r3
    mov.l @(4, r15), r4
    shll2 r6
    mov.l .L_backup_status_0602A1BC, r2
    add #0x8, r15
    shll r6
    add r3, r6
    mov.l .L_save_device_status_of_0602A1B8, r3
    shll2 r6
    exts.w r6, r6
    add r3, r6
    jmp @r2
    lds.l @r15+, pr
