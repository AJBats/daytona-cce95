/* pad_port_ask: CCE's 0600C4C6-0600C56D
 * Gives the SMPC the command for it (INTBACK, 10h). */
    .global pad_port_ask
pad_port_ask:
    mov.l .L_pad_port_state_0600C540, r4
    mov.b @r4, r0
    extu.b r0, r0
    cmp/eq #0x4, r0
    bf .L_0600C4D4
    rts
    mov #0x1, r0
.L_0600C4D4:
    mov.l .L_pool_0600C544, r6
    mov #0x1, r5
    mov #0x3, r2
    mov.b r2, @r4
    mov.b @r6, r3
    extu.b r3, r3
    and r5, r3
    cmp/eq r5, r3
    bf .L_0600C548
    rts
    mov #0x1, r0
.L_wpool_0600C4EA:
    .2byte 0x00F0
    .balign 4
.L_pad_port_rest_memory_0600C4EC:
    .4byte pad_port_rest_memory
.L_pad_port_data_from_0600C4F0:
    .4byte pad_port_data_from
.L_pad_port_rest_end_0600C4F4:
    .4byte pad_port_rest_end
.L_pad_port_data_step_0600C4F8:
    .4byte pad_port_data_step
.L_pad_port_register_0600C4FC:
    .4byte pad_port_register
.L_pad_port_bytes_kept_0600C500:
    .4byte pad_port_bytes_kept
.L_pad_port_max_bytes_0600C504:
    .4byte pad_port_max_bytes
.L_pad_port_device_count_0600C508:
    .4byte pad_port_device_count
.L_pad_port_records_filling_0600C50C:
    .4byte pad_port_records_filling
.L_pad_port_wants_kind_0600C510:
    .4byte pad_port_wants_kind
.L_pad_port_wants_size_0600C514:
    .4byte pad_port_wants_size
.L_pad_port_wants_data_0600C518:
    .4byte pad_port_wants_data
.L_pad_port_data_goes_on_0600C51C:
    .4byte pad_port_data_goes_on
.L_pad_port_data_whole_0600C520:
    .4byte pad_port_data_whole
.L_pad_port_skips_rest_0600C524:
    .4byte pad_port_skips_rest
.L_console_time_is_in_0600C528:
    .4byte console_time_is_in
.L_pad_port_port_0600C52C:
    .4byte pad_port_port
.L_pad_port_interrupt_count_0600C530:
    .4byte pad_port_interrupt_count
.L_pad_port_devices_left_0600C534:
    .4byte pad_port_devices_left
.L_pad_port_continue_bit_0600C538:
    .4byte pad_port_continue_bit
.L_pad_port_ports_filling_0600C53C:
    .4byte pad_port_ports_filling
.L_pad_port_state_0600C540:
    .4byte pad_port_state
.L_pool_0600C544:
    .4byte 0x20100063
.L_0600C548:
    mov.b r5, @r6
    mov.l .L_smpc_command_bytes_0600C65C, r5
    mov.l .L_pool_0600C660, r2
    mov.b @r5, r3
    mov.l .L_pool_0600C664, r1
    mov.b r3, @r2
    mov.b @(1, r5), r0
    mov #0x10, r2
    mov.l .L_pool_0600C668, r3
    mov.b r0, @r1
    mov.b @(2, r5), r0
    mov #0x2, r1
    mov.b r0, @r3
    mov.l .L_pool_0600C66C, r0
    mov.b r2, @r0
    mov #0x0, r0
    mov.b r1, @r4
    rts
    nop
