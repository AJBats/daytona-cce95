/* unused_start_vdp1_dma: CCE's 0600720A-0600720F
 * Starts the DMA that init_vdp1_list prepared. */
    .global unused_start_vdp1_dma
unused_start_vdp1_dma:
    mov.l .L_dma_start_0600726C, r3
    jmp @r3
    mov #0x0, r4
