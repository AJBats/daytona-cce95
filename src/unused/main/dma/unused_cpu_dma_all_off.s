/* unused_cpu_dma_all_off: CCE's 06010336-06010341
 * Stops both channels. */
    .global unused_cpu_dma_all_off
unused_cpu_dma_all_off:
    mov #-0x50, r5
    mov.l @r5, r4
    mov #-0x2, r3
    and r3, r4
    rts
    mov.l r4, @r5
