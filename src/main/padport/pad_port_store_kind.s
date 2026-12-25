/* pad_port_store_kind: CCE's 0600C5B2-0600C5CB
 * Writes a device's kind to its record. */
    .global pad_port_store_kind
pad_port_store_kind:
    mov.l .L_pad_port_max_bytes_0600C67C, r1
    mov.l .L_pad_port_device_count_0600C670, r0
    mov.b @r1, r3
    mov.l @r0, r2
    extu.b r3, r3
    add #0x2, r3
    mul.l r2, r3
    mov.l .L_pad_port_records_filling_0600C680, r2
    sts macl, r3
    mov.l @r2, r1
    add r1, r3
    rts
    mov.b r4, @r3
