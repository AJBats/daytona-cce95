/* pad_port_fill_missing: CCE's 0600C56E-0600C5B1
 * Fills the records of devices that weren't there. */
    .global pad_port_fill_missing
pad_port_fill_missing:
    mov.l r14, @-r15
    mov.l r13, @-r15
    mov.l r12, @-r15
    sts.l pr, @-r15
    mov.w .L_wpool_0600C65A, r12
    mov.l .L_pad_port_device_count_0600C670, r13
    mov.l .L_pad_port_devices_left_0600C674, r14
    bra .L_0600C594
    nop
.L_0600C580:
    bsr pad_port_store_kind
    mov r12, r4
    bsr pad_port_store_size
    mov #0xF, r4
    mov.l @r14, r2
    add #-0x1, r2
    mov.l r2, @r14
    mov.l @r13, r3
    add #0x1, r3
    mov.l r3, @r13
.L_0600C594:
    mov.l @r14, r2
    cmp/pl r2
    bf .L_0600C5A8
    mov.l .L_pad_port_max_devices_0600C678, r3
    mov.l .L_pad_port_device_count_0600C670, r0
    mov.w @r3, r1
    mov.l @r0, r2
    extu.w r1, r1
    cmp/ge r1, r2
    bf .L_0600C580
.L_0600C5A8:
    lds.l @r15+, pr
    mov.l @r15+, r12
    mov.l @r15+, r13
    rts
    mov.l @r15+, r14
