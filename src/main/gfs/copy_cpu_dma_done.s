/* copy_cpu_dma_done: CCE's 0600D90E-0600D93D
 * r0 = 1 while that runs; at its end copies the last odd bytes. */
    .global copy_cpu_dma_done
copy_cpu_dma_done:
    sts.l pr, @-r15
    mov.l .L_cpu_dma_done_0600D9F8, r3
    add #-0x4, r15
    mov.l r4, @r15
    jsr @r3
    nop
    tst r0, r0
    bf .L_0600D926
    add #0x4, r15
    lds.l @r15+, pr
    rts
    mov #0x1, r0
.L_0600D926:
    mov.l .L_cpu_dma_rest_0600D9F4, r6
    mov.l .L_cpu_dma_rest_0600D9F4, r5
    mov.l @(4, r6), r6
    mov.l @(8, r5), r5
    mov.l .L_cpu_dma_rest_0600D9F4, r4
    bsr copy_last_bytes
    mov.l @r4, r4
    mov #0x0, r0
    add #0x4, r15
    lds.l @r15+, pr
    rts
    nop
