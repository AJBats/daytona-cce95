/* serial_send_dma: CCE's 060089A6-06008A17
 * Lets the DMA send the r5 bytes at r4 by the serial port. */
    .global serial_send_dma
serial_send_dma:
    add #-0x4, r15
    mov.w .L_wpool_06008A30, r6
.L_060089AA:
    mov.w .L_wpool_06008A3C, r0
    mov.l @(r0, r6), r0
    tst r0, r0
    bf .L_060089AA
    mov.l .L_serial_dma_source_06008A54, r7
    mov.l .L_pool_06008A4C, r3
    mov.l r4, @r7
    mov.l .L_serial_dma_send_count_06008A58, r2
    and r5, r3
    mov.w .L_wpool_06008A40, r0
    mov.l r3, @r2
    mov.l @(r0, r6), r1
    mov #0x4, r3
    mov.w .L_wpool_06008A34, r4
    mov.l r1, @r15
    mov.w .L_wpool_06008A40, r0
    mov r4, r2
    mov.l @(r0, r6), r1
    add #0x3, r2
    and r3, r1
    mov.l r1, @(r0, r6)
    mov.b @(2, r4), r0
    and #0x7F, r0
    mov.b r0, @(2, r4)
    mov.l @r7, r1
    mov.w .L_wpool_06008A42, r0
    mov.l r1, @(r0, r6)
    add #0x4, r0
    mov.l r2, @(r0, r6)
    mov.l .L_serial_dma_send_count_06008A58, r2
    add #0x4, r0
    mov.l @r2, r1
    mov.l r1, @(r0, r6)
    mov #0x2, r0
    mov.b r0, @(1, r6)
    mov.w .L_wpool_06008A38, r0
    tst r5, r5
    mov.l @(r0, r6), r3
    mov.l r3, @r15
    mov.w .L_wpool_06008A38, r0
    mov #0x9, r3
    mov.l @(r0, r6), r1
    and r3, r1
    mov.l r1, @(r0, r6)
    bt .L_06008A0E
    mov.w .L_wpool_06008A40, r0
    mov.w .L_wpool_06008A44, r1
    mov.l @(r0, r6), r2
    or r1, r2
    mov.l r2, @(r0, r6)
.L_06008A0E:
    mov.b @(2, r4), r0
    or #0x80, r0
    mov.b r0, @(2, r4)
    rts
    add #0x4, r15
