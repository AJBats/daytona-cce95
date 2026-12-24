/* copy_cpu_dma1_done: CCE's 0600D996-0600D999
 * copy_cpu_dma_done for channel 1. */
    .global copy_cpu_dma1_done
copy_cpu_dma1_done:
    bra copy_cpu_dma_done
    mov #0x1, r4
