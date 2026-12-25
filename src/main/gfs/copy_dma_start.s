/* copy_dma_start: CCE's 0600D748-0600D7DD
 * Copies by the SCU's DMA. */
    .global copy_dma_start
copy_dma_start:
    mov.l r14, @-r15
    mov.l r13, @-r15
    sts.l pr, @-r15
    mov r4, r13
    add #-0x28, r15
    tst r13, r13
    bt .L_0600D7D4
    tst r7, r7
    mov.l r6, @r15
    mov.l r13, @(4, r15)
    mov.l @(52, r15), r3
    mov.l r3, @(8, r15)
    bf/s .L_0600D76A
    mov #0x0, r14
    mov.l r14, @(12, r15)
    bra .L_0600D76E
    nop
.L_0600D76A:
    mov.w .L_wpool_0600D790, r2
    mov.l r2, @(12, r15)
.L_0600D76E:
    tst r5, r5
    bf/s .L_0600D77A
    mov #0x1, r4
    mov.l r14, @(16, r15)
    bra .L_0600D7AC
    nop
.L_0600D77A:
    mov.l .L_pool_0600D79C, r5
    mov.l .L_pool_0600D7A0, r2
    and r13, r5
    cmp/hs r2, r5
    bf .L_0600D7A8
    mov.l .L_pool_0600D7A4, r1
    cmp/hs r1, r5
    bt .L_0600D7A8
    mov.l r4, @(16, r15)
    bra .L_0600D7AC
    nop
.L_wpool_0600D790:
    .2byte 0x0100
    .2byte 0xFFFF
    .balign 4
.L_divide_hardware_0600D794:
    .4byte divide_hardware
.L_gfs_drive_get_block_0600D798:
    .4byte gfs_drive_get_block
.L_pool_0600D79C:
    .4byte 0x0FFFFFFF
.L_pool_0600D7A0:
    .4byte SOUND_RAM_NO_CACHE_BIT
.L_pool_0600D7A4:
    .4byte SCU_NO_CACHE_BIT
.L_0600D7A8:
    mov #0x2, r2
    mov.l r2, @(16, r15)
.L_0600D7AC:
    mov.l r14, @(20, r15)
    mov #0x7, r3
    mov.l r14, @(24, r15)
    mov #0x3, r2
    mov.l r14, @(28, r15)
    mov.l r3, @(32, r15)
    mov.l r2, @(36, r15)
    mov.l .L_dma_copying_0600D890, r3
    mov.l .L_dma_setup_0600D894, r2
    mov.l r4, @r3
    mov r15, r4
    jsr @r2
    mov r14, r5
    mov.l .L_dma_start_0600D898, r3
    jsr @r3
    mov r14, r4
    mov.l @(52, r15), r5
    mov.l .L_cache_forget_0600D89C, r3
    jsr @r3
    mov r13, r4
.L_0600D7D4:
    add #0x28, r15
    lds.l @r15+, pr
    mov.l @r15+, r13
    rts
    mov.l @r15+, r14
