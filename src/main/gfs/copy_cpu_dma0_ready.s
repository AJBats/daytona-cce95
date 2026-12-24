/* copy_cpu_dma0_ready: CCE's 0600D93E-0600D941
 * copy_cpu_dma_ready for channel 0. */
    .global copy_cpu_dma0_ready
copy_cpu_dma0_ready:
    bra copy_cpu_dma_ready
    mov #0x0, r4
