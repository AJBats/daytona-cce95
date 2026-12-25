/* pad_port_store_data: CCE's 0600C42A-0600C471
 * Writes a device's bytes to its record. */
    .global pad_port_store_data
pad_port_store_data:
    mov.l r14, @-r15
    mov.l r13, @-r15
    mov.l r12, @-r15
    mov.l .L_pad_port_bytes_kept_0600C500, r12
    mov.l .L_pad_port_data_step_0600C4F8, r13
    mov.l .L_pad_port_data_from_0600C4F0, r14
    mov.l .L_pad_port_max_bytes_0600C504, r7
    mov.l .L_pad_port_device_count_0600C508, r6
    mov.l .L_pad_port_records_filling_0600C50C, r5
    bra .L_0600C462
    mov #0x0, r4
.L_0600C440:
    mov.b @r7, r2
    extu.b r2, r2
    mov.l @r6, r3
    add #0x2, r2
    mov.l @r5, r1
    mul.l r3, r2
    mov.b @r13, r0
    sts macl, r2
    mov.l @r14, r3
    extu.b r0, r0
    mul.l r4, r0
    add r1, r2
    add r4, r2
    sts macl, r0
    mov.b @(r0, r3), r0
    add #0x1, r4
    mov.b r0, @(2, r2)
.L_0600C462:
    mov.b @r12, r3
    extu.b r3, r3
    cmp/hs r3, r4
    bf .L_0600C440
    mov.l @r15+, r12
    mov.l @r15+, r13
    rts
    mov.l @r15+, r14
