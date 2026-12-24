/* copy_cpu_dma_ready: CCE's 0600D808-0600D80B
 * Returns 1. */
    .global copy_cpu_dma_ready
copy_cpu_dma_ready:
    rts
    mov #0x1, r0
