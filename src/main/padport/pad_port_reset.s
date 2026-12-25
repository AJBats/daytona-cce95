/* pad_port_reset: CCE's 0600C472-0600C4C5
 * Starts afresh for the next reading. */
    .global pad_port_reset
pad_port_reset:
    mov #0x1, r3
    mov.l .L_pad_port_wants_kind_0600C510, r2
    mov #0x0, r4
    mov.l .L_pad_port_wants_data_0600C518, r1
    mov.b r3, @r2
    mov.l .L_pad_port_wants_size_0600C514, r3
    mov.b r4, @r3
    mov.b r4, @r1
    mov.l .L_pad_port_data_goes_on_0600C51C, r2
    mov.l .L_pad_port_data_whole_0600C520, r3
    mov.b r4, @r2
    mov.b r4, @r3
    mov.l .L_pad_port_skips_rest_0600C524, r1
    mov.l .L_console_time_is_in_0600C528, r2
    mov.b r4, @r1
    mov.b r4, @r2
    mov.l .L_pad_port_device_count_0600C508, r3
    mov.l .L_pad_port_port_0600C52C, r1
    mov.l r4, @r3
    mov.l r4, @r1
    mov.l .L_pad_port_interrupt_count_0600C530, r2
    mov.l .L_pad_port_devices_left_0600C534, r3
    mov.l r4, @r2
    mov.l r4, @r3
    mov.l .L_pad_port_continue_bit_0600C538, r1
    mov.w .L_wpool_0600C4EA, r6
    mov.b r4, @r1
    mov.l .L_pad_port_ports_filling_0600C53C, r5
    mov.l @r5, r2
    mov.b r6, @r2
    mov.l @r5, r0
    mov #0x1, r2
    add r0, r2
    mov.b r4, @r2
    mov.l @r5, r0
    add #0x2, r0
    mov.b r6, @r0
    mov.l @r5, r2
    mov r4, r0
    add #0x2, r2
    rts
    mov.b r0, @(1, r2)
