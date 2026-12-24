/* cpu_dma_set_all: CCE's 060101EC-06010233
 * Sets the register both of the CPU's DMA channels share. */
    .global cpu_dma_set_all
cpu_dma_set_all:
    mov.l @(8, r4), r3
    mov #-0x50, r6
    mov #0x1, r7
    and r7, r3
    cmp/eq r7, r3
    bf/s .L_06010202
    mov.l @r6, r5
    mov #-0x9, r3
    mov.l @r4, r2
    and r3, r5
    or r2, r5
.L_06010202:
    mov #0x8, r7
    mov.l @(8, r4), r3
    and r7, r3
    cmp/eq r7, r3
    bf/s .L_06010216
    mov #0x2, r7
    mov #-0x2, r3
    mov.l @(4, r4), r2
    and r3, r5
    or r2, r5
.L_06010216:
    mov.l @(8, r4), r3
    and r7, r3
    cmp/eq r7, r3
    bf/s .L_06010224
    mov #0x4, r7
    mov #-0x5, r3
    and r3, r5
.L_06010224:
    mov.l @(8, r4), r2
    and r7, r2
    cmp/eq r7, r2
    bf .L_06010230
    mov #-0x3, r2
    and r2, r5
.L_06010230:
    rts
    mov.l r5, @r6
