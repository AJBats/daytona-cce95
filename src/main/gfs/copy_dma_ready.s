/* copy_dma_ready: CCE's 0600D744-0600D747
 * Returns 1. */
    .global copy_dma_ready
copy_dma_ready:
    rts
    mov #0x1, r0
