/* find_save_devices: CCE's 06036D00-06036D51
 * Starts the BIOS's backup library with the reset button off, then list_save_devices. */
    .global find_save_devices
find_save_devices:
    mov.l r14, @-r15
    mov #0x1, r14
    mov.l r13, @-r15
    sts.l pr, @-r15
    mov.l .L_pool_06036DFC, r13
.L_06036D0A:
    mov.b @r13, r2
    extu.b r2, r2
    and r14, r2
    cmp/eq r14, r2
    bt .L_06036D0A
    mov.b r14, @r13
    mov #0x1A, r2
    mov.l .L_pool_06036E00, r3
    mov.b r2, @r3
.L_06036D1C:
    mov.b @r13, r0
    extu.b r0, r0
    tst r14, r0
    bf .L_06036D1C
    mov.l .L_save_device_parts_06036E04, r6
    mov.l .L_backup_work_06036E08, r5
    mov.l .L_pool_06036E0C, r4
    mov.l .L_backup_init_06036E10, r3
    jsr @r3
    nop
.L_06036D30:
    mov.b @r13, r3
    extu.b r3, r3
    and r14, r3
    cmp/eq r14, r3
    bt .L_06036D30
    mov #0x19, r3
    mov.l .L_pool_06036E00, r2
    mov.b r14, @r13
    mov.b r3, @r2
.L_06036D42:
    mov.b @r13, r0
    extu.b r0, r0
    tst r14, r0
    bf .L_06036D42
    lds.l @r15+, pr
    mov.l @r15+, r13
    bra list_save_devices
    mov.l @r15+, r14
