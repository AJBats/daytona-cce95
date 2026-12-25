/* save_device_status: CCE's 06036E1C-06036E4B
 * Asks the free space of listed partition r4. */
    .global save_device_status
save_device_status:
    sts.l pr, @-r15
    add #-0x8, r15
    mov.l .L_backup_select_partition_06036F10, r3
    mov.w r4, @r15
    mov.w @r15, r4
    extu.w r4, r4
    mov.l r4, @(4, r15)
    jsr @r3
    mov #0x0, r5
    mov.w @r15, r6
    mov.w .L_wpool_06036F0A, r5
    mov r6, r3
    mov.l @(4, r15), r4
    shll2 r6
    mov.l .L_backup_status_06036F18, r2
    add #0x8, r15
    shll r6
    add r3, r6
    mov.l .L_save_device_status_of_06036F14, r3
    shll2 r6
    exts.w r6, r6
    add r3, r6
    jmp @r2
    lds.l @r15+, pr
