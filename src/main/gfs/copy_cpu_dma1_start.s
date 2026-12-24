/* copy_cpu_dma1_start: CCE's 0600D970-0600D995
 * copy_cpu_dma_start for channel 1. */
    .global copy_cpu_dma1_start
copy_cpu_dma1_start:
    sts.l pr, @-r15
    add #-0x10, r15
    mov.l r4, @r15
    mov.l r5, @(4, r15)
    mov.l r6, @(8, r15)
    mov.l r7, @(12, r15)
    mov.l @(20, r15), r3
    mov.l r3, @-r15
    mov.l @(16, r15), r2
    mov.l r2, @-r15
    mov.l @(16, r15), r7
    mov.l @(12, r15), r6
    mov.l @(8, r15), r5
    bsr copy_cpu_dma_start
    mov #0x1, r4
    add #0x18, r15
    lds.l @r15+, pr
    rts
    nop
