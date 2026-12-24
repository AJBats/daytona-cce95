/* init_vdp1_list: CCE's 060071B6-06007209
 * Prepares the DMA that would copy a list of VDP1 commands from 0601B000, and clears the list. */
    .global init_vdp1_list
init_vdp1_list:
    mov.l r14, @-r15
    mov.l r13, @-r15
    mov #0x0, r14
    mov.l .L_vdp1_list_dma_06007260, r4
    sts.l pr, @-r15
    mov.l .L_pool_0600725C, r13
    mov.l r13, @r4
    mov.l .L_pool_0600724C, r3
    mov.l r3, @(4, r4)
    mov.l .L_pool_06007264, r2
    mov.l r2, @(8, r4)
    mov.w .L_wpool_0600722E, r3
    mov #0x1, r2
    mov.l r3, @(12, r4)
    mov #0x7, r3
    mov.l r2, @(16, r4)
    mov #0x3, r2
    mov.l r14, @(20, r4)
    mov.l r14, @(24, r4)
    mov.l r14, @(28, r4)
    mov.l r3, @(32, r4)
    mov.l r2, @(36, r4)
    mov.l .L_dma_setup_06007268, r3
    jsr @r3
    mov r14, r5
    mov.w .L_wpool_06007230, r4
    mov r13, r5
.L_060071EC:
    mov.l r14, @r5
    add #-0x3, r4
    add #0x4, r5
    tst r4, r4
    mov.l r14, @r5
    add #0x4, r5
    mov.l r14, @r5
    bf/s .L_060071EC
    add #0x4, r5
    mov.l .L_pool_06007248, r3
    mov.w r3, @r13
    lds.l @r15+, pr
    mov.l @r15+, r13
    rts
    mov.l @r15+, r14
