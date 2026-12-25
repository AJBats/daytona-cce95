/* pad_port_get: CCE's 0600BBC4-0600BDDD
 * Gives the pads' data that has come in, ready sorted, and asks for the next. Also watches the
 * reset button. */
    .global pad_port_get
pad_port_get:
    mov.l r14, @-r15
    mov.l r13, @-r15
    mov.l r12, @-r15
    mov #0x0, r13
    mov.l .L_pad_port_mode_0600BC44, r3
    mov.l r11, @-r15
    sts.l pr, @-r15
    add #-0x8, r15
    mov.l r4, @r15
    mov.l r5, @(4, r15)
    mov.b @r3, r4
    extu.b r4, r0
    cmp/eq #0x1, r0
    bt/s .L_0600BC48
    mov r0, r4
    mov r4, r0
    cmp/eq #0x2, r0
    bt .L_0600BC48
    mov.l @r15, r3
    mov.l r13, @r3
    bra .L_0600BDD0
    mov #0x1, r0
.L_wpool_0600BBF0:
    .2byte 0xFF0F
.L_wpool_0600BBF2:
    .2byte 0xFF7F
    .balign 4
.L_console_time_is_in_0600BBF4:
    .4byte console_time_is_in
.L_pad_port_max_bytes_0600BBF8:
    .4byte pad_port_max_bytes
.L_pad_port_max_devices_0600BBFC:
    .4byte pad_port_max_devices
.L_pad_port_every_0600BC00:
    .4byte pad_port_every
.L_pad_port_memory_0600BC04:
    .4byte pad_port_memory
.L_pad_port_calls_0600BC08:
    .4byte pad_port_calls
.L_console_times_0600BC0C:
    .4byte console_times
.L_console_time_filling_0600BC10:
    .4byte console_time_filling
.L_console_time_ready_0600BC14:
    .4byte console_time_ready
.L_pad_port_port_bytes_0600BC18:
    .4byte pad_port_port_bytes
.L_pad_port_ports_filling_0600BC1C:
    .4byte pad_port_ports_filling
.L_pad_port_ports_ready_0600BC20:
    .4byte pad_port_ports_ready
.L_pad_port_records_ready_0600BC24:
    .4byte pad_port_records_ready
.L_pad_port_records_filling_0600BC28:
    .4byte pad_port_records_filling
.L_pad_port_rest_memory_0600BC2C:
    .4byte pad_port_rest_memory
.L_console_time_is_new_0600BC30:
    .4byte console_time_is_new
.L_pad_port_interrupt_0600BC34:
    .4byte pad_port_interrupt
.L_set_interrupt_routine_0600BC38:
    .4byte set_interrupt_routine
.L_pool_0600BC3C:
    .4byte 0x06000344
.L_pad_port_state_0600BC40:
    .4byte pad_port_state
.L_pad_port_mode_0600BC44:
    .4byte pad_port_mode
.L_0600BC48:
    mov.l .L_reset_button_0600BD2C, r5
    mov #0x10, r6
    mov.l .L_reset_button_calls_0600BD30, r4
    mov.l .L_pool_0600BD34, r2
    mov.b @r2, r3
    extu.b r3, r3
    and r6, r3
    cmp/eq r6, r3
    bf/s .L_0600BC74
    mov #0x3, r7
    mov.l @r4, r1
    add #0x1, r1
    mov.l r1, @r4
    mov r1, r3
    cmp/ge r7, r3
    bf .L_0600BC78
    mov #0x1, r0
    mov.b r0, @r5
    mov.l @r4, r3
    add #-0x1, r3
    bra .L_0600BC78
    mov.l r3, @r4
.L_0600BC74:
    mov.b r13, @r5
    mov.l r13, @r4
.L_0600BC78:
    mov.l .L_pad_port_calls_0600BD38, r4
    mov.l .L_pad_port_every_0600BD3C, r2
    mov.l @r4, r1
    mov.b @r2, r3
    extu.b r3, r3
    cmp/ge r3, r1
    bt .L_0600BC90
    mov.l @r4, r0
    add #0x1, r0
    mov.l r0, @r4
    bra .L_0600BDD0
    mov #0x0, r0
.L_0600BC90:
    mov.l r13, @r4
    mov.l .L_pad_port_missed_0600BD40, r11
    mov.l .L_pad_port_state_0600BD44, r4
    mov.l .L_pad_port_ports_filling_0600BD48, r12
    mov.b @r4, r5
    mov.l .L_pad_port_device_count_0600BD4C, r3
    mov.l @r3, r1
    tst r1, r1
    bt/s .L_0600BCB4
    extu.b r5, r5
    mov.b @r4, r0
    extu.b r0, r0
    cmp/eq #0x2, r0
    bt .L_0600BCB4
    mov.b @r4, r0
    extu.b r0, r0
    cmp/eq #0x3, r0
    bf .L_0600BD64
.L_0600BCB4:
    mov r5, r0
    cmp/eq #0x4, r0
    bt .L_0600BCC0
    mov #0x4, r2
    bra .L_0600BCC2
    mov.b r2, @r4
.L_0600BCC0:
    mov.b r13, @r4
.L_0600BCC2:
    mov.b @r4, r2
    tst r2, r2
    bf .L_0600BCCE
    mov.b @r11, r3
    add #0x1, r3
    mov.b r3, @r11
.L_0600BCCE:
    mov.b @r11, r2
    extu.b r2, r2
    cmp/ge r7, r2
    bf .L_0600BD5C
    mov.l .L_pad_port_wants_size_0600BD50, r3
    mov.b @r3, r0
    extu.b r0, r0
    cmp/eq #0x1, r0
    bf .L_0600BCE4
    bsr pad_port_store_size
    mov #0xF, r4
.L_0600BCE4:
    mov.l .L_pad_port_port_0600BD54, r14
    mov.l .L_pad_port_devices_left_0600BD58, r2
    mov.l @r2, r3
    cmp/pl r3
    bf .L_0600BCF4
    mov.l @r14, r0
    add #0x1, r0
    mov.l r0, @r14
.L_0600BCF4:
    bsr pad_port_fill_missing
    nop
    mov.w .L_wpool_0600BD28, r5
    bra .L_0600BD1A
    mov #0x2, r4
.L_0600BCFE:
    mov r13, r0
    mov.l @r14, r3
    shll r3
    mov.l @r12, r2
    add r2, r3
    mov.b r5, @r3
    mov.l @r14, r3
    mov.l @r12, r2
    shll r3
    add r2, r3
    mov.b r0, @(1, r3)
    mov.l @r14, r3
    add #0x1, r3
    mov.l r3, @r14
.L_0600BD1A:
    mov.l @r14, r2
    cmp/ge r4, r2
    bf .L_0600BCFE
    mov.b @r11, r1
    add #-0x1, r1
    bra .L_0600BD6E
    mov.b r1, @r11
.L_wpool_0600BD28:
    .2byte 0x00F0
    .2byte 0xFFFF
    .balign 4
.L_reset_button_0600BD2C:
    .4byte reset_button
.L_reset_button_calls_0600BD30:
    .4byte reset_button_calls
.L_pool_0600BD34:
    .4byte 0x20100061
.L_pad_port_calls_0600BD38:
    .4byte pad_port_calls
.L_pad_port_every_0600BD3C:
    .4byte pad_port_every
.L_pad_port_missed_0600BD40:
    .4byte pad_port_missed
.L_pad_port_state_0600BD44:
    .4byte pad_port_state
.L_pad_port_ports_filling_0600BD48:
    .4byte pad_port_ports_filling
.L_pad_port_device_count_0600BD4C:
    .4byte pad_port_device_count
.L_pad_port_wants_size_0600BD50:
    .4byte pad_port_wants_size
.L_pad_port_port_0600BD54:
    .4byte pad_port_port
.L_pad_port_devices_left_0600BD58:
    .4byte pad_port_devices_left
.L_0600BD5C:
    bsr pad_port_merge
    nop
    bra .L_0600BD6E
    nop
.L_0600BD64:
    mov r5, r0
    cmp/eq #0x4, r0
    bt .L_0600BD6C
    mov.b r13, @r11
.L_0600BD6C:
    mov.b r13, @r4
.L_0600BD6E:
    mov.l .L_console_time_is_new_0600BE8C, r4
    mov.l .L_pad_port_swap_0600BE90, r5
    mov.l .L_console_time_is_in_0600BE94, r3
    mov.b @r3, r0
    extu.b r0, r0
    cmp/eq #0x1, r0
    bf .L_0600BD92
    mov.l .L_console_time_ready_0600BE9C, r6
    mov #0x1, r1
    mov.b r1, @r4
    mov.l .L_console_time_filling_0600BE98, r4
    mov.l @r4, r2
    mov.l r2, @r5
    mov.l @r6, r1
    mov.l r1, @r4
    mov.l @r5, r2
    bra .L_0600BD94
    mov.l r2, @r6
.L_0600BD92:
    mov.b r13, @r4
.L_0600BD94:
    mov.l .L_pad_port_ports_swap_0600BEA0, r4
    mov.l @r12, r3
    mov.l .L_pad_port_ports_ready_0600BEA4, r7
    mov.l r3, @r4
    mov.l @r7, r2
    mov.l r2, @r12
    mov.l @r4, r3
    mov.l r3, @r7
    mov.l .L_pad_port_records_filling_0600BEA8, r6
    mov.l @r6, r2
    mov.l .L_pad_port_records_ready_0600BEAC, r4
    mov.l r2, @r5
    mov.l @r4, r3
    mov.l r3, @r6
    mov.l @r5, r2
    mov.l r2, @r4
    mov.l @r15, r3
    mov.l r2, @r3
    mov.l @(4, r15), r3
    mov.l @r7, r2
    mov.l r2, @r3
    bsr pad_port_reset
    nop
    add #0x8, r15
    lds.l @r15+, pr
    mov.l @r15+, r11
    mov.l @r15+, r12
    mov.l @r15+, r13
    bra pad_port_ask
    mov.l @r15+, r14
.L_0600BDD0:
    add #0x8, r15
    lds.l @r15+, pr
    mov.l @r15+, r11
    mov.l @r15+, r12
    mov.l @r15+, r13
    rts
    mov.l @r15+, r14
