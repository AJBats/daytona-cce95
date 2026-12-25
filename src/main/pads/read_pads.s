/* read_pads: CCE's 060063FC-06006649
 * Fills the two pad records from what the console's controller chip reported: held, pressed,
 * repeating. Knows the pad (02), the wheel (13), the 3D pad (15, 16). */
    .global read_pads
read_pads:
    mov.l r14, @-r15
    mov.l r13, @-r15
    mov.l r12, @-r15
    mov.l r10, @-r15
    mov.l r9, @-r15
    mov.l r8, @-r15
    sts.l pr, @-r15
    sts.l macl, @-r15
    mov.l .L_pad_port_ports_06006520, r5
    add #-0x28, r15
    mov.l .L_pad_port_data_06006524, r4
    mov.l read_pads_get, r3
    jsr @r3
    nop
    mov.l .L_pads_0600652C, r10
    mov #0x0, r7
    mov.l .L_pad_types_06006530, r6
    mov #0x2, r9
    mov.w .L_wpool_0600651C, r4
    mov #0x0, r14
    mov.w .L_wpool_0600651A, r13
    add r10, r7
    mov r14, r12
.L_0600642A:
    mov r7, r5
    mov.b r13, @r6
    mov r14, r0
    mov.w r14, @r7
    add #0x1, r6
    mov.w r0, @(2, r5)
    add #0xC, r7
    mov.w r0, @(4, r5)
    add #0x2, r12
    mov r4, r0
    extu.b r12, r3
    mov.b r0, @(8, r5)
    cmp/ge r9, r3
    mov.b r0, @(9, r5)
    mov r14, r0
    mov.b r0, @(10, r5)
    mov.b r0, @(11, r5)
    mov.b r13, @r6
    mov r7, r5
    mov.w r0, @r7
    add #0xC, r7
    mov.w r0, @(2, r5)
    mov.w r0, @(4, r5)
    mov r4, r0
    mov.b r0, @(8, r5)
    mov.b r0, @(9, r5)
    mov r14, r0
    mov.b r0, @(10, r5)
    mov.b r0, @(11, r5)
    bf/s .L_0600642A
    add #0x1, r6
    mov.l .L_no_pads_reported_06006534, r5
    mov.l .L_pad_port_ports_06006520, r3
    mov.l @r3, r2
    mov.b @(1, r2), r0
    tst r0, r0
    bf .L_0600648C
    mov.b @r5, r2
    tst r2, r2
    bf .L_0600648E
    mov #0x2, r1
    mov.l .L_smpc_command_byte_1_06006538, r4
    mov #0x1, r3
    mov.l .L_smpc_command_byte_1_06006538, r2
    mov.b @r4, r4
    or r1, r4
    mov.b r4, @r2
    bra .L_06006636
    mov.b r3, @r5
.L_0600648C:
    mov.b r14, @r5
.L_0600648E:
    mov #0x18, r0
    mov.l .L_pad_port_data_06006524, r3
    mov.l @r3, r2
    mov.l r2, @(4, r15)
    mov.b r14, @(r0, r15)
    mov.l r14, @(32, r15)
    mov.l r14, @(28, r15)
    mov.l r14, @(20, r15)
    bra .L_06006628
    mov r14, r12
.L_060064A2:
    mov r14, r0
    mov.b r0, @(8, r15)
    mov.l @(4, r15), r13
    bra .L_060065BC
    nop
.L_060064AC:
    mov.b @r13, r2
    extu.b r2, r2
    mov.w .L_wpool_0600651E, r3
    cmp/eq r3, r2
    bf .L_060064BA
    bra .L_060065B4
    nop
.L_060064BA:
    extu.b r12, r4
    mov.l .L_pad_types_06006530, r2
    mov r13, r5
    mov.l r4, @(36, r15)
    mov r13, r6
    mov.b @r13, r3
    add #0x2, r5
    mov.b @(1, r13), r0
    mov r12, r8
    add r2, r4
    or r3, r0
    mov.b r0, @r4
    add #0x3, r6
    mov r12, r3
    shll r8
    add r3, r8
    shll2 r8
    exts.b r8, r8
    mov r8, r2
    mov r13, r0
    add #0x4, r0
    mov.l r0, @r15
    mov r13, r0
    add #0x5, r0
    mov.l r0, @(16, r15)
    mov r13, r0
    add #0x6, r0
    mov.l r0, @(12, r15)
    mov.b @r4, r0
    extu.b r0, r0
    cmp/eq #0x2, r0
    bt/s .L_0600650C
    add r10, r2
    cmp/eq #0x13, r0
    bt .L_0600653C
    cmp/eq #0x15, r0
    bt .L_06006550
    cmp/eq #0x16, r0
    bt .L_06006570
    bra .L_06006592
    nop
.L_0600650C:
    mov.b @r5, r4
    extu.b r4, r4
    mov.b @r6, r3
    shll8 r4
    extu.b r3, r3
    bra .L_06006594
    add r3, r4
.L_wpool_0600651A:
    .2byte 0x00FF
.L_wpool_0600651C:
    .2byte 0x0080
.L_wpool_0600651E:
    .2byte 0x00F0
    .balign 4
.L_pad_port_ports_06006520:
    .4byte pad_port_ports
.L_pad_port_data_06006524:
    .4byte pad_port_data
    /* read_pads's address of pad_port_get. The bot puts its own here. */
    .global read_pads_get
read_pads_get:
    .4byte pad_port_get
.L_pads_0600652C:
    .4byte pads
.L_pad_types_06006530:
    .4byte pad_types
.L_no_pads_reported_06006534:
    .4byte no_pads_reported
.L_smpc_command_byte_1_06006538:
    .4byte smpc_command_byte_1
.L_0600653C:
    mov.b @r5, r4
    extu.b r4, r4
    mov.b @r6, r3
    shll8 r4
    mov.l @r15, r0
    extu.b r3, r3
    mov.b @r0, r0
    add r3, r4
    bra .L_06006594
    mov.b r0, @(8, r2)
.L_06006550:
    mov.b @r5, r4
    extu.b r4, r4
    mov.b @r6, r3
    shll8 r4
    mov.l @r15, r0
    extu.b r3, r3
    mov.b @r0, r0
    add r3, r4
    mov.b r0, @(8, r2)
    mov.l @(16, r15), r0
    mov.b @r0, r0
    mov.b r0, @(9, r2)
    mov.l @(12, r15), r0
    mov.b @r0, r0
    bra .L_06006594
    mov.b r0, @(10, r2)
.L_06006570:
    bsr stick_to_buttons
    mov r13, r4
    mov r0, r4
    mov r8, r5
    mov.l @r15, r0
    add r10, r5
    mov.b @r0, r0
    mov.b r0, @(8, r5)
    mov.l @(16, r15), r0
    mov.b @r0, r0
    mov.b r0, @(9, r5)
    mov.l @(12, r15), r0
    mov.b @r0, r0
    mov.b r0, @(10, r5)
    mov.b @(7, r13), r0
    bra .L_06006594
    mov.b r0, @(11, r5)
.L_06006592:
    mov.l .L_pool_060067D0, r4
.L_06006594:
    mov.l .L_pad_repeat_delays_060067D4, r3
    not r4, r5
    mov.l .L_pad_repeat_counters_060067D8, r2
    mov r8, r4
    add r10, r4
    mov.w r5, @r4
    mov.l @(36, r15), r6
    mov #0xD, r5
    muls.w r5, r12
    add r3, r6
    mov.b @r6, r6
    sts macl, r5
    exts.b r5, r5
    bsr pad_pressed_and_repeat
    add r2, r5
    add #0x1, r12
.L_060065B4:
    mov.b @(8, r15), r0
    add #0x8, r13
    add #0x1, r0
    mov.b r0, @(8, r15)
.L_060065BC:
    extu.b r12, r3
    cmp/ge r9, r3
    bt .L_060065DA
    mov.b @(8, r15), r0
    mov.l .L_pad_port_ports_060067DC, r3
    mov.l r0, @-r15
    mov.l @(24, r15), r2
    mov.l @r3, r1
    add r2, r1
    mov.b @(1, r1), r0
    mov.l @r15+, r2
    cmp/hs r0, r2
    bt .L_060065DA
    bra .L_060064AC
    nop
.L_060065DA:
    mov.l .L_pad_port_ports_060067DC, r3
    mov.l @(28, r15), r2
    mov.l @r3, r1
    add r2, r1
    mov.b @(1, r1), r0
    tst r0, r0
    bt .L_060065EE
    extu.b r12, r2
    tst r2, r2
    bf .L_060065F6
.L_060065EE:
    add #0x1, r12
    mov.l @(4, r15), r3
    bra .L_0600660A
    add #0x8, r3
.L_060065F6:
    mov.l .L_pad_port_ports_060067DC, r1
    mov.l @(32, r15), r3
    mov.l @r1, r2
    add r3, r2
    mov.b @(1, r2), r0
    mov.l @(4, r15), r3
    extu.b r0, r0
    shll2 r0
    shll r0
    add r0, r3
.L_0600660A:
    mov #0x18, r0
    mov.l r3, @(4, r15)
    mov.b @(r0, r15), r1
    add #0x1, r1
    mov #0x18, r0
    mov.b r1, @(r0, r15)
    mov.l @(32, r15), r3
    add #0x2, r3
    mov.l r3, @(32, r15)
    mov.l @(28, r15), r2
    add #0x2, r2
    mov.l r2, @(28, r15)
    mov.l @(20, r15), r3
    add #0x2, r3
    mov.l r3, @(20, r15)
.L_06006628:
    mov #0x18, r0
    mov.b @(r0, r15), r2
    extu.b r2, r2
    cmp/ge r9, r2
    bt .L_06006636
    bra .L_060064A2
    nop
.L_06006636:
    add #0x28, r15
    lds.l @r15+, macl
    lds.l @r15+, pr
    mov.l @r15+, r8
    mov.l @r15+, r9
    mov.l @r15+, r10
    mov.l @r15+, r12
    mov.l @r15+, r13
    rts
    mov.l @r15+, r14
