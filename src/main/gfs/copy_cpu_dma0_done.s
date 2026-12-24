/* copy_cpu_dma0_done: CCE's 0600D968-0600D96B
 * copy_cpu_dma_done for channel 0. */
    .global copy_cpu_dma0_done
copy_cpu_dma0_done:
    bra copy_cpu_dma_done
    mov #0x0, r4
