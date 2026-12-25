/* pad_port_check_count: CCE's 0600C390-0600C3A7
 * Ends the taking apart when all the devices asked for are in. */
    .global pad_port_check_count
pad_port_check_count:
    mov.l .L_pad_port_max_devices_0600C3E0, r2
    mov.w @r2, r3
    mov.l .L_pad_port_device_count_0600C3E4, r0
    extu.w r3, r3
    mov.l @r0, r1
    cmp/ge r3, r1
    bf .L_0600C3A4
    mov #0x1, r3
    mov.l .L_pad_port_state_0600C3E8, r1
    mov.b r3, @r1
.L_0600C3A4:
    rts
    nop
