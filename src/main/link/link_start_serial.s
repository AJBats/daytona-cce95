/* link_start_serial: CCE's 06008098-060080F9
 * On the slave CPU: sets the serial port up for the cable, with its interrupts. */
    .global link_start_serial
link_start_serial:
    mov.l r14, @-r15
    stc sr, r0
    mov.w .L_wpool_060081A6, r3
    sts.l pr, @-r15
    and r3, r0
    or #0xF0, r0
    ldc r0, sr
    mov #0x2, r2
    mov.w .L_wpool_060081A8, r1
    mov #0x1, r3
    mov.w .L_wpool_060081AA, r0
    mov #0x0, r5
    mov.b r2, @r1
    mov.b r3, @r0
    mov.l .L_serial_init_060081B8, r3
    jsr @r3
    mov #0x5, r4
    mov.w .L_wpool_060081AC, r4
    mov.l .L_pool_060081BC, r14
    mov.b @r4, r0
    mov.l .L_link_sent_interrupt_060081C0, r5
    or #0x40, r0
    mov.b r0, @r4
    mov.l @r14, r2
    jsr @r2
    mov #0x62, r4
    mov.l @r14, r3
    mov.l .L_link_receive_interrupt_060081C4, r5
    jsr @r3
    mov #0x61, r4
    mov.l @r14, r2
    mov.l .L_link_error_interrupt_060081C8, r5
    jsr @r2
    mov #0x60, r4
    mov.w .L_wpool_060081AE, r4
    stc sr, r0
    mov.w .L_wpool_060081B0, r3
    mov.w @r4, r2
    mov.l .L_pool_060081CC, r1
    and r3, r2
    or r1, r2
    mov.w r2, @r4
    mov.w .L_wpool_060081A6, r2
    and r2, r0
    or #0xE0, r0
    ldc r0, sr
    lds.l @r15+, pr
    rts
    mov.l @r15+, r14
