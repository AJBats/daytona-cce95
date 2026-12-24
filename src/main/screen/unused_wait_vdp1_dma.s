/* unused_wait_vdp1_dma: CCE's 06007210-06007273
 * Waits for that DMA to end. */
    .global unused_wait_vdp1_dma
unused_wait_vdp1_dma:
    mov.l r14, @-r15
    sts.l pr, @-r15
    mov.l .L_dma_busy_06007270, r14
    add #-0x4, r15
.L_06007218:
    mov r15, r4
    jsr @r14
    mov #0x0, r5
    mov.l @r15, r0
    cmp/eq #0x1, r0
    bt .L_06007218
    add #0x4, r15
    lds.l @r15+, pr
    rts
    mov.l @r15+, r14
.L_wpool_0600722C:
    .2byte 0x58E0
.L_wpool_0600722E:
    .2byte 0x0100
.L_wpool_06007230:
    .2byte 0x3000
    .2byte 0xFFFF
    .balign 4
.L_vdp1_tvmr_06007234:
    .4byte vdp1_tvmr
.L_pool_06007238:
    .4byte 0x25D00000
.L_pool_0600723C:
    .4byte 0x25D00002
.L_pool_06007240:
    .4byte 0x25D00004
.L_pool_06007244:
    .4byte 0x25D00008
.L_pool_06007248:
    .4byte 0x00008000
.L_pool_0600724C:
    .4byte 0x25C00000
.L_frame_ready_06007250:
    .4byte frame_ready
.L_pool_06007254:
    .4byte 0x25D00006
.L_pool_06007258:
    .4byte 0x0000FFF7
.L_pool_0600725C:
    .4byte 0x0601B000
.L_vdp1_list_dma_06007260:
    .4byte vdp1_list_dma
.L_pool_06007264:
    .4byte 0x0000C000
.L_dma_setup_06007268:
    .4byte dma_setup
.L_dma_start_0600726C:
    .4byte dma_start
.L_dma_busy_06007270:
    .4byte dma_busy
