/* unused_serial_receive_dma: CCE's 060088F0-0600895F
 * Lets the DMA fill r4 with r5 bytes from the serial port. */
    .global unused_serial_receive_dma
unused_serial_receive_dma:
    mov.l .L_serial_dma_target_06008A48, r7
    add #-0x4, r15
    mov.l .L_pool_06008A4C, r3
    mov.l r4, @r7
    mov.l .L_serial_dma_receive_count_06008A50, r2
    and r5, r3
    mov.w .L_wpool_06008A30, r4
    mov.l r3, @r2
    mov.w .L_wpool_06008A32, r0
    mov.l @(r0, r4), r3
    mov.w .L_wpool_06008A32, r0
    mov.l r3, @r15
    mov.l @(r0, r4), r1
    mov #0x4, r3
    mov.w .L_wpool_06008A34, r6
    and r3, r1
    mov.l r1, @(r0, r4)
    mov r6, r1
    mov.b @(2, r6), r0
    add #0x5, r1
    and #0xBF, r0
    mov.b r0, @(2, r6)
    mov.w .L_wpool_06008A36, r0
    mov.l r1, @(r0, r4)
    mov.l @r7, r2
    add #0x4, r0
    mov.l r2, @(r0, r4)
    add #0x4, r0
    mov.l .L_serial_dma_receive_count_06008A50, r2
    mov.l @r2, r1
    mov.l r1, @(r0, r4)
    mov #0x1, r0
    mov.b r0, @(2, r4)
    tst r5, r5
    mov.w .L_wpool_06008A38, r0
    mov.l @(r0, r4), r3
    mov.w .L_wpool_06008A38, r0
    mov.l r3, @r15
    mov.l @(r0, r4), r1
    mov #0x9, r3
    and r3, r1
    mov.l r1, @(r0, r4)
    bt .L_06008950
    mov.w .L_wpool_06008A32, r0
    mov.w .L_wpool_06008A3A, r1
    mov.l @(r0, r4), r2
    or r1, r2
    mov.l r2, @(r0, r4)
.L_06008950:
    mov.b @(4, r6), r0
    and #0xC7, r0
    mov.b r0, @(4, r6)
    mov.b @(2, r6), r0
    or #0x40, r0
    mov.b r0, @(2, r6)
    rts
    add #0x4, r15
