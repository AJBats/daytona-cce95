/* cpu_dma_setup: CCE's 06010234-06010311
 * Sets the CPU's DMA channel r5 from the record r4. */
    .global cpu_dma_setup
cpu_dma_setup:
    mov.l @(36, r4), r3
    mov #0x1, r7
    mov r5, r6
    shll2 r6
    and r7, r3
    cmp/eq r7, r3
    bf/s .L_0601024C
    shll2 r6
    mov.l @r4, r2
    mov r6, r3
    add #-0x80, r3
    mov.l r2, @r3
.L_0601024C:
    mov.l @(36, r4), r3
    mov #0x2, r7
    and r7, r3
    cmp/eq r7, r3
    bf/s .L_06010260
    mov #0x4, r7
    mov.l @(4, r4), r2
    mov r6, r3
    add #-0x7C, r3
    mov.l r2, @r3
.L_06010260:
    mov.l @(36, r4), r3
    and r7, r3
    cmp/eq r7, r3
    bf/s .L_06010272
    mov r6, r7
    mov r6, r3
    mov.l @(8, r4), r2
    add #-0x78, r3
    mov.l r2, @r3
.L_06010272:
    add #-0x74, r7
    mov.l @(36, r4), r0
    and #0x8, r0
    cmp/eq #0x8, r0
    bf/s .L_0601028E
    mov.l @r7, r6
    mov.l .L_pool_06010370, r2
    mov.l @(12, r4), r3
    and r2, r6
    shll8 r3
    shll2 r3
    shll2 r3
    shll2 r3
    or r3, r6
.L_0601028E:
    mov.l @(36, r4), r0
    and #0x10, r0
    cmp/eq #0x10, r0
    bf/s .L_060102A6
    mov.l @(36, r4), r0
    mov.w .L_wpool_06010362, r3
    and r3, r6
    mov.l @(16, r4), r2
    shll8 r2
    shll2 r2
    shll2 r2
    or r2, r6
.L_060102A6:
    and #0x20, r0
    cmp/eq #0x20, r0
    bf/s .L_060102B6
    mov.l @(36, r4), r0
    mov.w .L_wpool_06010364, r2
    mov.l @(20, r4), r3
    and r2, r6
    or r3, r6
.L_060102B6:
    and #0x40, r0
    cmp/eq #0x40, r0
    bf .L_060102C4
    mov.w .L_wpool_06010366, r3
    and r3, r6
    mov.l @(24, r4), r2
    or r2, r6
.L_060102C4:
    mov.l @(36, r4), r0
    mov #-0x11, r3
    mov.w .L_wpool_06010368, r1
    mov #-0x9, r2
    and r3, r6
    and #0x80, r0
    cmp/eq r1, r0
    bf/s .L_060102DE
    and r2, r6
    mov #-0x5, r0
    mov.l @(28, r4), r3
    and r0, r6
    or r3, r6
.L_060102DE:
    mov.w .L_wpool_0601036A, r3
    mov.l @(36, r4), r2
    and r3, r2
    cmp/eq r3, r2
    bf .L_060102EC
    mov #-0x3, r2
    and r2, r6
.L_060102EC:
    mov.l r6, @r7
    mov.w .L_wpool_0601036C, r6
    mov.l @(36, r4), r3
    and r6, r3
    cmp/eq r6, r3
    bf .L_0601030E
    mov.l @(32, r4), r0
    cmp/eq #0x1, r0
    bt/s .L_06010306
    mov r0, r6
    mov r6, r0
    cmp/eq #0x2, r0
    bf .L_0601030E
.L_06010306:
    mov.w .L_wpool_0601036E, r3
    mov.l @(32, r4), r2
    add r3, r5
    mov.b r2, @r5
.L_0601030E:
    rts
    nop
