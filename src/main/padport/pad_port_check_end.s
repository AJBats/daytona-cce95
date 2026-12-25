/* pad_port_check_end: CCE's 0600C3A8-0600C3F3
 * Ends it when the SMPC's registers are read out; more is to come if the SMPC says so. */
    .global pad_port_check_end
pad_port_check_end:
    mov.l .L_pool_0600C3EC, r5
    mov.l .L_pad_port_register_0600C3F0, r2
    mov.l @r2, r3
    cmp/hs r5, r3
    bf .L_0600C3C4
    mov #0x20, r4
    mov.b @r5, r3
    extu.b r3, r3
    and r4, r3
    cmp/eq r4, r3
    bf .L_0600C3C4
    mov #0x2, r3
    mov.l .L_pad_port_state_0600C3E8, r1
    mov.b r3, @r1
.L_0600C3C4:
    rts
    nop
.L_wpool_0600C3C8:
    .2byte 0x0080
    .2byte 0xFFFF
    .balign 4
.L_pad_port_wants_kind_0600C3CC:
    .4byte pad_port_wants_kind
.L_pad_port_bytes_left_0600C3D0:
    .4byte pad_port_bytes_left
.L_pad_port_port_0600C3D4:
    .4byte pad_port_port
.L_pool_0600C3D8:
    .4byte 0x20100001
.L_pad_port_continue_bit_0600C3DC:
    .4byte pad_port_continue_bit
.L_pad_port_max_devices_0600C3E0:
    .4byte pad_port_max_devices
.L_pad_port_device_count_0600C3E4:
    .4byte pad_port_device_count
.L_pad_port_state_0600C3E8:
    .4byte pad_port_state
.L_pool_0600C3EC:
    .4byte 0x20100061
.L_pad_port_register_0600C3F0:
    .4byte pad_port_register
