/* dma_setup: CCE's 06009938-0600998B
 * Sets a channel (r5) of the SCU's DMA from the record r4. */
    .global dma_setup
dma_setup:
    mov.l r14, @-r15
    mov #0x1, r6
    mov.l @(36, r4), r3
    mov r5, r14
    shll2 r14
    shll2 r14
    shll r14
    and r6, r3
    cmp/eq r6, r3
    bf/s .L_06009954
    mov #0x2, r5
    mov.l .L_pool_06009A70, r0
    mov.l @r4, r3
    mov.l r3, @(r0, r14)
.L_06009954:
    mov.l @(36, r4), r2
    and r5, r2
    cmp/eq r5, r2
    bf .L_06009962
    mov.l .L_pool_06009A74, r0
    mov.l @(4, r4), r2
    mov.l r2, @(r0, r14)
.L_06009962:
    mov.l .L_pool_06009A78, r0
    mov.l @(8, r4), r3
    mov.l r3, @(r0, r14)
    mov.l @(16, r4), r3
    add #0x4, r0
    mov.l @(12, r4), r2
    or r3, r2
    mov.l r2, @(r0, r14)
    add #0x8, r0
    mov.l @(24, r4), r3
    shll16 r3
    mov.l @(20, r4), r2
    or r2, r3
    mov.l @(28, r4), r1
    shll8 r1
    mov.l @(32, r4), r2
    or r1, r3
    or r2, r3
    mov.l r3, @(r0, r14)
    rts
    mov.l @r15+, r14
