/* serial_init: CCE's 0600877C-06008881
 * Sets the CPU's serial port to r4's speed setting, with the DMA off. */
    .global serial_init
serial_init:
    mov.l r14, @-r15
    mov #0x0, r6
    mov.w .L_wpool_060088C2, r7
    mov.l r13, @-r15
    mov.l r12, @-r15
    mov r6, r12
    mov.l .L_pool_060088E0, r13
    sts.l pr, @-r15
    sts.l macl, @-r15
    add #-0x10, r15
    mov.l .L_serial_clock_dividers_060088D8, r3
    mov r15, r2
    mov.l .L_serial_clock_bits_060088DC, r0
    add #0x8, r2
    mov.l @r3, r1
    mov.l r1, @r2
    mov.l @(4, r3), r1
    mov.l r1, @(4, r2)
    mov.l @r0, r1
    mov r15, r2
    add #0x4, r2
    mov.l r1, @r2
    bra .L_060087B2
    mov #0x4, r14
.L_060087AC:
    cmp/gt r13, r12
    bt/s .L_060087BA
    add #0x1, r12
.L_060087B2:
    mov.b @(4, r7), r0
    extu.b r0, r0
    tst r14, r0
    bt .L_060087AC
.L_060087BA:
    mov r6, r0
    mov.w .L_wpool_060088C4, r14
    mov #0x3, r13
    mov.b r0, @(2, r7)
    mov.w .L_wpool_060088C6, r0
    mov.l @(r0, r14), r3
    mov.l r3, @r15
    mov.w .L_wpool_060088C6, r0
    mov.l r6, @(r0, r14)
    add #-0x24, r0
    mov.l @(r0, r14), r3
    mov.w .L_wpool_060088C8, r0
    mov.l r3, @r15
    mov.l r6, @(r0, r14)
    add #0x10, r0
    mov.l @(r0, r14), r3
    mov.l r3, @r15
    mov.w .L_wpool_060088CA, r0
    mov.l r6, @(r0, r14)
    add #-0x14, r0
    mov.l r6, @(r0, r14)
    add #0x10, r0
    mov.l r6, @(r0, r14)
    mov.b r5, @r7
    mov r4, r0
    mov.b r0, @(1, r7)
    mov r6, r0
    mov.b r0, @(2, r7)
    mov.w .L_wpool_060088CC, r6
    mov.b @(6, r6), r0
    extu.b r0, r0
    and r13, r0
    cmp/eq r13, r0
    bt .L_06008846
    mov r5, r1
    mov.b @(2, r6), r0
    mov r15, r3
    extu.b r0, r12
    shll8 r12
    mov.b @(3, r6), r0
    and r13, r1
    extu.b r0, r0
    add r0, r12
    mov.b @(6, r6), r0
    mov r15, r2
    shll r1
    add #0x8, r3
    add r3, r1
    extu.b r0, r0
    mov.l .L_divide_long_060088E4, r3
    add #0x4, r2
    mov.w @r1, r1
    and r13, r0
    mul.l r4, r1
    mov.b @(r0, r2), r0
    sts macl, r1
    jsr @r3
    extu.b r0, r0
    add #0x1, r0
    add r0, r12
.L_06008832:
    mov.b @(2, r6), r0
    extu.b r0, r4
    shll8 r4
    mov.b @(3, r6), r0
    extu.b r0, r0
    add r0, r4
    sub r12, r4
    exts.w r4, r4
    cmp/pz r4
    bf .L_06008832
.L_06008846:
    mov.w .L_wpool_060088CE, r4
    mov.w .L_wpool_060088D0, r3
    mov.w @r4, r2
    mov.w .L_wpool_060088D2, r0
    and r3, r2
    mov.w r2, @r4
    mov.l .L_pool_060088E8, r2
    mov.w @(r0, r4), r1
    and r2, r1
    mov.w r1, @(r0, r4)
    mov #0x9, r1
    mov.w .L_wpool_060088C6, r0
    mov.l @(r0, r14), r0
    mov.l r0, @r15
    mov.w .L_wpool_060088C6, r0
    mov.l r1, @(r0, r14)
    mov.b @(4, r7), r0
    extu.b r0, r0
    mov.l r0, @r15
    mov.w .L_wpool_060088D4, r0
    mov.b r0, @(4, r7)
    mov #0x30, r0
    mov.b r0, @(2, r7)
    add #0x10, r15
    lds.l @r15+, macl
    lds.l @r15+, pr
    mov.l @r15+, r12
    mov.l @r15+, r13
    rts
    mov.l @r15+, r14
