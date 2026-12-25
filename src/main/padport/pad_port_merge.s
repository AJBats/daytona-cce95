/* pad_port_merge: CCE's 0600C5E8-0600C62D
 * Puts a reading that was cut short together with the one before. The name is a guess. */
    .global pad_port_merge
pad_port_merge:
    sts.l pr, @-r15
    add #-0x18, r15
    mov.l .L_pad_port_records_filling_0600C680, r2
    mov r15, r4
    mov.l .L_pad_port_ports_filling_0600C688, r0
    mov.l @r2, r3
    mov.l r3, @r15
    mov.l .L_pad_port_records_ready_0600C684, r3
    mov.l @r3, r1
    mov.l r1, @(4, r15)
    mov.l @r0, r1
    mov.l r1, @(8, r15)
    mov.l .L_pad_port_ports_ready_0600C68C, r1
    mov.l @r1, r2
    mov.l .L_pad_port_device_count_0600C670, r0
    mov.l r2, @(12, r15)
    mov.l @r0, r2
    mov.l r2, @(16, r15)
    mov.l .L_pad_port_interrupt_count_0600C690, r2
    mov.l @r2, r3
    mov.l r3, @(20, r15)
    bsr pad_port_merge_port
    nop
    extu.b r0, r0
    tst r0, r0
    bt .L_0600C626
    mov r15, r4
    bsr pad_port_merge_port
    nop
    extu.b r0, r0
    tst r0, r0
.L_0600C626:
    add #0x18, r15
    lds.l @r15+, pr
    rts
    nop
