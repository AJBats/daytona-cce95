/* pad_port_merge_port: CCE's 0600C62E-0600C85F
 * pad_port_merge's work for one of the two ports. The name is a guess. */
    .global pad_port_merge_port
pad_port_merge_port:
    mov.l r14, @-r15
    mov.l r13, @-r15
    mov.l r12, @-r15
    mov.l r11, @-r15
    mov.l r10, @-r15
    mov.l r9, @-r15
    mov.l r8, @-r15
    add #-0x4, r15
    mov.l @(20, r4), r3
    cmp/pl r3
    bt/s .L_0600C694
    mov #0x0, r13
    mov.l @(8, r4), r1
    mov.l @(12, r4), r3
    mov.b @r3, r2
    mov.b r2, @r1
    mov.l @(8, r4), r3
    mov.l @(12, r4), r0
    mov.b @(1, r0), r0
    mov.b r0, @(1, r3)
    bra .L_0600C69A
    nop
.L_wpool_0600C65A:
    .2byte 0x00F0
    .balign 4
.L_smpc_command_bytes_0600C65C:
    .4byte smpc_command_bytes
.L_pool_0600C660:
    .4byte SMPC_IREG0
.L_pool_0600C664:
    .4byte SMPC_IREG1
.L_pool_0600C668:
    .4byte SMPC_IREG2
.L_pool_0600C66C:
    .4byte SMPC_COMREG
.L_pad_port_device_count_0600C670:
    .4byte pad_port_device_count
.L_pad_port_devices_left_0600C674:
    .4byte pad_port_devices_left
.L_pad_port_max_devices_0600C678:
    .4byte pad_port_max_devices
.L_pad_port_max_bytes_0600C67C:
    .4byte pad_port_max_bytes
.L_pad_port_records_filling_0600C680:
    .4byte pad_port_records_filling
.L_pad_port_records_ready_0600C684:
    .4byte pad_port_records_ready
.L_pad_port_ports_filling_0600C688:
    .4byte pad_port_ports_filling
.L_pad_port_ports_ready_0600C68C:
    .4byte pad_port_ports_ready
.L_pad_port_interrupt_count_0600C690:
    .4byte pad_port_interrupt_count
.L_0600C694:
    mov.l @(20, r4), r2
    add #-0x1, r2
    mov.l r2, @(20, r4)
.L_0600C69A:
    mov.l @(8, r4), r3
    mov.b @(1, r3), r0
    extu.b r0, r0
    mov.l @(16, r4), r3
    cmp/gt r3, r0
    bt .L_0600C6C4
    mov r13, r10
    mov.l @(12, r4), r5
    mov r13, r12
    mov.l @(8, r4), r7
    mov.b @(1, r5), r0
    mov.l @(16, r4), r3
    extu.b r0, r5
    mov.b @(1, r7), r0
    mov r5, r14
    mov r5, r9
    extu.b r0, r7
    mov r7, r6
    sub r7, r3
    bra .L_0600C72C
    mov.l r3, @(16, r4)
.L_0600C6C4:
    mov.l @(8, r4), r3
    mov.b @(1, r3), r0
    mov.l @(12, r4), r3
    mov r0, r2
    mov.b @(1, r3), r0
    cmp/hi r0, r2
    bt/s .L_0600C6F0
    mov.l @(16, r4), r6
    mov.l @(8, r4), r5
    mov r13, r12
    mov.l @(12, r4), r9
    mov.b @(1, r5), r0
    mov.l @(16, r4), r7
    extu.b r0, r5
    mov.b @(1, r9), r0
    mov r5, r10
    sub r7, r10
    mov r7, r14
    extu.b r0, r0
    mov r0, r9
    bra .L_0600C72A
    sub r5, r9
.L_0600C6F0:
    mov.l @(12, r4), r2
    mov.b @(1, r2), r0
    mov.l @(16, r4), r3
    extu.b r0, r0
    cmp/gt r3, r0
    bt/s .L_0600C712
    mov r13, r9
    mov r13, r10
    mov.l @(8, r4), r12
    mov.b @(1, r12), r0
    mov.l @(16, r4), r3
    extu.b r0, r12
    mov.l @(12, r4), r14
    sub r3, r12
    mov.b @(1, r14), r0
    bra .L_0600C72A
    extu.b r0, r14
.L_0600C712:
    mov.l @(12, r4), r7
    mov.l @(16, r4), r5
    mov.b @(1, r7), r0
    mov.l @(8, r4), r12
    mov r5, r14
    extu.b r0, r7
    mov r7, r10
    mov.b @(1, r12), r0
    sub r5, r10
    extu.b r0, r0
    mov r0, r12
    sub r7, r12
.L_0600C72A:
    mov.l r13, @(16, r4)
.L_0600C72C:
    mov.l .L_pad_port_max_devices_0600C7B4, r8
    mov.l .L_pad_port_device_count_0600C7B8, r7
    mov.l .L_pad_port_max_bytes_0600C7BC, r5
    bra .L_0600C7C6
    nop
.L_0600C736:
    mov.b @r5, r11
    mov.l @r4, r2
    extu.b r11, r11
    add #0x2, r11
    mul.l r6, r11
    sts macl, r3
    add r2, r3
    mul.l r14, r11
    mov.l @(4, r4), r2
    sts macl, r1
    add r2, r1
    mov.b @r1, r0
    mov.b r0, @r3
    mov.b @r5, r11
    extu.b r11, r11
    mov.l @r4, r2
    add #0x2, r11
    mul.l r6, r11
    sts macl, r3
    mul.l r14, r11
    add r2, r3
    mov.l @(4, r4), r2
    sts macl, r0
    add r2, r0
    mov.b @(1, r0), r0
    mov.b r0, @(1, r3)
    bra .L_0600C79A
    mov r13, r11
.L_0600C76E:
    mov.b @r5, r2
    extu.b r2, r2
    add #0x2, r2
    mov.l r2, @r15
    mul.l r6, r2
    mov.l @r4, r1
    sts macl, r2
    mov.l @(4, r4), r0
    add r11, r2
    mov r2, r3
    add #0x2, r3
    mov.l @r15, r2
    add r3, r1
    mul.l r14, r2
    sts macl, r2
    add r11, r2
    mov r2, r3
    add #0x2, r3
    add r3, r0
    mov.b @r0, r2
    add #0x1, r11
    mov.b r2, @r1
.L_0600C79A:
    mov.b @r5, r3
    extu.b r3, r3
    cmp/ge r3, r11
    bf .L_0600C76E
    mov.l @r7, r3
    add #0x1, r3
    mov.l r3, @r7
    mov.w @r8, r2
    extu.w r2, r2
    cmp/ge r2, r3
    bf .L_0600C7C0
    bra .L_0600C84A
    mov #0x0, r0
    .balign 4
.L_pad_port_max_devices_0600C7B4:
    .4byte pad_port_max_devices
.L_pad_port_device_count_0600C7B8:
    .4byte pad_port_device_count
.L_pad_port_max_bytes_0600C7BC:
    .4byte pad_port_max_bytes
.L_0600C7C0:
    add #0x1, r14
    add #0x1, r6
    add #-0x1, r10
.L_0600C7C6:
    cmp/pl r10
    bt .L_0600C736
    cmp/pl r12
    mov.w .L_wpool_0600C85C, r13
    bf/s .L_0600C80E
    mov #0xF, r14
.L_0600C7D2:
    mov r14, r0
    mov.b @r5, r3
    extu.b r3, r3
    mov.l @r4, r2
    add #0x2, r3
    mul.l r6, r3
    sts macl, r3
    add r2, r3
    mov.b r13, @r3
    mov.b @r5, r3
    extu.b r3, r3
    mov.l @r4, r2
    add #0x2, r3
    mul.l r6, r3
    sts macl, r3
    add r2, r3
    mov.b r0, @(1, r3)
    mov.l @r7, r3
    add #0x1, r3
    mov.l r3, @r7
    mov.w @r8, r2
    extu.w r2, r2
    cmp/ge r2, r3
    bf .L_0600C806
    bra .L_0600C84A
    mov #0x0, r0
.L_0600C806:
    add #-0x1, r12
    cmp/pl r12
    bt/s .L_0600C7D2
    add #0x1, r6
.L_0600C80E:
    cmp/pl r9
    mov.b @r5, r3
    extu.b r3, r3
    mov.l @(8, r4), r2
    add #0x2, r3
    mov.b @(1, r2), r0
    extu.b r0, r0
    mul.l r0, r3
    mov.l @r4, r2
    sts macl, r3
    add r3, r2
    mov.l r2, @r4
    mov.b @r5, r3
    mov.l @(12, r4), r2
    extu.b r3, r3
    mov.b @(1, r2), r0
    add #0x2, r3
    mov.l @(4, r4), r2
    extu.b r0, r0
    mul.l r0, r3
    mov #0x1, r0
    sts macl, r3
    add r3, r2
    mov.l r2, @(4, r4)
    mov.l @(8, r4), r3
    add #0x2, r3
    mov.l r3, @(8, r4)
    mov.l @(12, r4), r2
    add #0x2, r2
    mov.l r2, @(12, r4)
.L_0600C84A:
    add #0x4, r15
    mov.l @r15+, r8
    mov.l @r15+, r9
    mov.l @r15+, r10
    mov.l @r15+, r11
    mov.l @r15+, r12
    mov.l @r15+, r13
    rts
    mov.l @r15+, r14
.L_wpool_0600C85C:
    .2byte 0x00F0
    .2byte 0x0000
