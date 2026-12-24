/* unused_serial_receive_stop: CCE's 06008960-06008977
 * Stops that DMA. */
    .global unused_serial_receive_stop
unused_serial_receive_stop:
    mov.w .L_wpool_06008A30, r4
    mov #0x0, r5
    mov.w .L_wpool_06008A32, r0
    add #-0x4, r15
    mov.l @(r0, r4), r3
    mov.l r3, @r15
    mov.w .L_wpool_06008A32, r0
    mov.l r5, @(r0, r4)
    mov r5, r0
    mov.b r0, @(2, r4)
    rts
    add #0x4, r15
