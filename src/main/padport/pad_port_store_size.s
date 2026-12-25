/* pad_port_store_size: CCE's 0600C5CC-0600C5E7
 * Writes how many bytes it sent. */
    .global pad_port_store_size
pad_port_store_size:
    mov.l .L_pad_port_max_bytes_0600C67C, r2
    mov.b @r2, r3
    mov.l .L_pad_port_device_count_0600C670, r0
    extu.b r3, r3
    mov.l @r0, r1
    add #0x2, r3
    mul.l r1, r3
    mov r4, r0
    mov.l .L_pad_port_records_filling_0600C680, r1
    sts macl, r3
    mov.l @r1, r2
    add r2, r3
    rts
    mov.b r0, @(1, r3)
