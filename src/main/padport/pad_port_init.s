/* pad_port_init: CCE's 0600BA00-0600BBC3
 * Sets up the reading of the pads through the SMPC, the console's controller chip: what to ask it
 * for (r4), how many devices, how many bytes each, and the memory for them. */
    .global pad_port_init
pad_port_init:
    mov.l r14, @-r15
    mov #0x0, r14
    mov.l .L_pad_port_missed_0600BAB4, r3
    mov r14, r0
    mov.l r13, @-r15
    mov.l r12, @-r15
    mov.l r11, @-r15
    sts.l pr, @-r15
    mov.l .L_reset_button_0600BAB8, r2
    add #-0x4, r15
    mov.l .L_reset_button_calls_0600BABC, r1
    mov.b r14, @r3
    mov.b r14, @r2
    mov.l r14, @r1
    mov.l .L_smpc_command_bytes_0600BAC0, r13
    mov.b r14, @r13
    mov.b r0, @(1, r13)
    mov.w .L_wpool_0600BAAE, r12
    mov.l .L_pool_0600BAC4, r3
    mov r12, r0
    mov.l .L_pool_0600BAC8, r2
    mov.b r0, @(2, r13)
    mov.b r14, @r3
    add #0x4, r3
    mov.b r14, @r2
    mov.l .L_pool_0600BACC, r1
    mov.l .L_pad_port_mode_0600BAD0, r2
    mov.b r14, @r1
    mov.b r14, @r3
    mov.b r4, @r2
    mov.b @r2, r0
    extu.b r0, r0
    cmp/eq #0x0, r0
    bt/s .L_0600BA52
    mov #0x1, r4
    cmp/eq #0x1, r0
    bt .L_0600BAA6
    cmp/eq #0x2, r0
    bt .L_0600BAE8
    bra .L_0600BAF2
    nop
.L_0600BA52:
    mov r14, r0
    mov.l .L_console_time_read_0600BAD4, r1
    mov.b r4, @r13
    mov.b r0, @(1, r13)
    mov.b r0, @r1
    mov.w .L_wpool_0600BAB0, r2
    stc sr, r0
    shlr2 r0
    shlr2 r0
    and #0xF, r0
    mov.l r0, @r15
    stc sr, r0
    and r2, r0
    or #0xF0, r0
    ldc r0, sr
    mov.l .L_pad_port_interrupt_0600BAD8, r5
    mov.l .L_set_interrupt_routine_0600BADC, r3
    jsr @r3
    mov #0x47, r4
    mov.l .L_pool_0600BAE0, r3
    mov.l @r3, r2
    mov.w .L_wpool_0600BAB2, r4
    jsr @r2
    mov #0x0, r5
    stc sr, r3
    mov.w .L_wpool_0600BAB0, r1
    mov.l .L_pad_port_state_0600BAE4, r2
    mov.b r14, @r2
    and r1, r3
    mov.l @r15, r0
    and #0xF, r0
    shll2 r0
    shll2 r0
    or r3, r0
    ldc r0, sr
    add #0x4, r15
    lds.l @r15+, pr
    mov.l @r15+, r11
    mov.l @r15+, r12
    mov.l @r15+, r13
    bra pad_port_ask
    mov.l @r15+, r14
.L_0600BAA6:
    mov #0x8, r0
    mov.b r14, @r13
    bra .L_0600BAF2
    mov.b r0, @(1, r13)
.L_wpool_0600BAAE:
    .2byte 0x00F0
.L_wpool_0600BAB0:
    .2byte 0xFF0F
.L_wpool_0600BAB2:
    .2byte 0xFF7F
    .balign 4
.L_pad_port_missed_0600BAB4:
    .4byte pad_port_missed
.L_reset_button_0600BAB8:
    .4byte reset_button
.L_reset_button_calls_0600BABC:
    .4byte reset_button_calls
.L_smpc_command_bytes_0600BAC0:
    .4byte smpc_command_bytes
.L_pool_0600BAC4:
    .4byte 0x20100079
.L_pool_0600BAC8:
    .4byte 0x2010007B
.L_pool_0600BACC:
    .4byte 0x2010007F
.L_pad_port_mode_0600BAD0:
    .4byte pad_port_mode
.L_console_time_read_0600BAD4:
    .4byte console_time_read
.L_pad_port_interrupt_0600BAD8:
    .4byte pad_port_interrupt
.L_set_interrupt_routine_0600BADC:
    .4byte set_interrupt_routine
.L_pool_0600BAE0:
    .4byte 0x06000344
.L_pad_port_state_0600BAE4:
    .4byte pad_port_state
.L_0600BAE8:
    mov.b r4, @r13
    mov #0x8, r0
    mov.l .L_console_time_is_in_0600BBF4, r1
    mov.b r0, @(1, r13)
    mov.b r14, @r1
.L_0600BAF2:
    mov #0x1B, r0
    mov.l .L_pad_port_every_0600BC00, r1
    mov.l .L_pad_port_max_bytes_0600BBF8, r11
    mov.l .L_pad_port_max_devices_0600BBFC, r2
    mov.b r6, @r11
    mov.w r5, @r2
    mov.b @(r0, r15), r3
    mov.l .L_pad_port_memory_0600BC04, r5
    mov #0xF, r0
    mov.b r3, @r1
    mov.l r7, @r5
    mov.l .L_pad_port_calls_0600BC08, r3
    mov.l r14, @r3
    mov.b @r11, r2
    extu.b r2, r2
    cmp/gt r0, r2
    bf .L_0600BB1A
    mov.b @(1, r13), r0
    or #0x50, r0
    mov.b r0, @(1, r13)
.L_0600BB1A:
    mov.l .L_console_times_0600BC0C, r4
    mov.l .L_console_time_filling_0600BC10, r2
    mov r4, r3
    mov.l .L_console_time_ready_0600BC14, r1
    mov.l r4, @r2
    mov.l .L_pad_port_port_bytes_0600BC18, r6
    add #0x7, r4
    mov.l .L_pad_port_ports_filling_0600BC1C, r0
    mov r6, r3
    mov.l r4, @r1
    mov.l r6, @r0
    mov.l .L_pad_port_ports_ready_0600BC20, r4
    add #0x4, r6
    mov.l r6, @r4
    mov r6, r3
    mov.b r12, @r3
    mov r14, r0
    mov.l @r4, r2
    mov.b r0, @(1, r2)
    mov.l @r4, r3
    add #0x2, r3
    mov.b r12, @r3
    mov.l @r4, r2
    add #0x2, r2
    mov.b r0, @(1, r2)
    mov.l @r5, r3
    mov.l .L_pad_port_records_ready_0600BC24, r2
    mov.l r3, @r2
    mov.b @r11, r4
    extu.b r4, r4
    add #0x2, r4
    mov.l .L_pad_port_max_devices_0600BBFC, r1
    mov.w @r1, r3
    mov.l .L_pad_port_records_filling_0600BC28, r0
    extu.w r3, r3
    mov.l .L_pad_port_rest_memory_0600BC2C, r1
    mul.l r3, r4
    mov.l @r5, r3
    sts macl, r4
    add r4, r3
    shll r4
    mov.l r3, @r0
    mov.l @r5, r2
    mov.l .L_console_time_is_new_0600BC30, r3
    add r2, r4
    mov.l r4, @r1
    bsr pad_port_reset
    mov.b r14, @r3
    stc sr, r0
    mov.w .L_wpool_0600BBF0, r3
    shlr2 r0
    shlr2 r0
    and #0xF, r0
    mov.l r0, @r15
    stc sr, r0
    and r3, r0
    or #0xF0, r0
    ldc r0, sr
    mov.l .L_pad_port_interrupt_0600BC34, r5
    mov.l .L_set_interrupt_routine_0600BC38, r2
    jsr @r2
    mov #0x47, r4
    mov.l .L_pool_0600BC3C, r2
    mov.w .L_wpool_0600BBF2, r4
    mov.l @r2, r3
    jsr @r3
    mov #0x0, r5
    mov.l .L_pad_port_state_0600BC40, r3
    stc sr, r2
    mov.w .L_wpool_0600BBF0, r1
    mov.b r14, @r3
    mov.l @r15, r0
    and r1, r2
    and #0xF, r0
    shll2 r0
    shll2 r0
    or r2, r0
    ldc r0, sr
    add #0x4, r15
    lds.l @r15+, pr
    mov.l @r15+, r11
    mov.l @r15+, r12
    mov.l @r15+, r13
    bra pad_port_ask
    mov.l @r15+, r14
