/* copy_dma_done: CCE's 0600D7DE-0600D807
 * r0 = 1 while that runs. */
    .global copy_dma_done
copy_dma_done:
    sts.l pr, @-r15
    mov.l .L_dma_busy_0600D8A0, r3
    add #-0x4, r15
    mov r15, r4
    jsr @r3
    mov #0x0, r5
    mov.l @r15, r0
    cmp/eq #0x1, r0
    bf .L_0600D7F8
    add #0x4, r15
    lds.l @r15+, pr
    rts
    mov #0x1, r0
.L_0600D7F8:
    mov.l .L_dma_copying_0600D890, r2
    mov #0x0, r4
    mov.l r4, @r2
    mov r4, r0
    add #0x4, r15
    lds.l @r15+, pr
    rts
    nop
