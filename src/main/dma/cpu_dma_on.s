/* cpu_dma_on: CCE's 06010312-06010323
 * Starts the CPU's DMA channel r4. */
    .global cpu_dma_on
cpu_dma_on:
    mov r4, r5
    shll2 r5
    shll2 r5
    add #-0x74, r5
    mov #0x1, r3
    mov.l @r5, r4
    or r3, r4
    rts
    mov.l r4, @r5
