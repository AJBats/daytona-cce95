/* cpu_dma_off: CCE's 06010324-06010335
 * Stops the CPU's DMA channel r4. */
    .global cpu_dma_off
cpu_dma_off:
    mov r4, r5
    shll2 r5
    shll2 r5
    add #-0x74, r5
    mov.l @r5, r4
    mov #-0x2, r3
    and r3, r4
    rts
    mov.l r4, @r5
