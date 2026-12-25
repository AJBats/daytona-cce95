/* unused_cpu_dma_errors: CCE's 06010342-06010353
 * Reads the DMA's error flags to r4. */
    .global unused_cpu_dma_errors
unused_cpu_dma_errors:
    mov #-0x50, r3
    mov.l @r3, r5
    mov #0x4, r2
    and r5, r2
    mov #0x2, r1
    mov.l r2, @r4
    and r1, r5
    rts
    mov.l r5, @(4, r4)
