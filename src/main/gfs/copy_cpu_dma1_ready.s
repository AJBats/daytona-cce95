/* copy_cpu_dma1_ready: CCE's 0600D96C-0600D96F
 * copy_cpu_dma_ready for channel 1. */
    .global copy_cpu_dma1_ready
copy_cpu_dma1_ready:
    bra copy_cpu_dma_ready
    mov #0x1, r4
