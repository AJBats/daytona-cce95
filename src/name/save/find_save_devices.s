/* find_save_devices: CCE's 0602B790-0602B7E1
 * Starts the BIOS's backup library with the reset button off, then list_save_devices. */
    .global find_save_devices
find_save_devices:
    mov.l r14, @-r15
    mov #0x1, r14
    mov.l r13, @-r15
    sts.l pr, @-r15
    mov.l .L_pool_0602B88C, r13
.L_0602B79A:
    mov.b @r13, r2
    extu.b r2, r2
    and r14, r2
    cmp/eq r14, r2
    bt .L_0602B79A
    mov.b r14, @r13
    mov #0x1A, r2
    mov.l .L_pool_0602B890, r3
    mov.b r2, @r3
.L_0602B7AC:
    mov.b @r13, r0
    extu.b r0, r0
    tst r14, r0
    bf .L_0602B7AC
    mov.l .L_save_device_parts_0602B894, r6
    mov.l .L_backup_work_0602B898, r5
    mov.l .L_pool_0602B89C, r4
    mov.l .L_backup_init_0602B8A0, r3
    jsr @r3
    nop
.L_0602B7C0:
    mov.b @r13, r3
    extu.b r3, r3
    and r14, r3
    cmp/eq r14, r3
    bt .L_0602B7C0
    mov #0x19, r3
    mov.l .L_pool_0602B890, r2
    mov.b r14, @r13
    mov.b r3, @r2
.L_0602B7D2:
    mov.b @r13, r0
    extu.b r0, r0
    tst r14, r0
    bf .L_0602B7D2
    lds.l @r15+, pr
    mov.l @r15+, r13
    bra list_save_devices
    mov.l @r15+, r14
