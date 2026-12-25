/* dma_busy: CCE's 06009A38-06009AA7
 * *r4 = 1 while the SCU's DMA channel r5 runs. */
    .global dma_busy
dma_busy:
    mov.w .L_wpool_06009A6A, r3
    stc sr, r0
    shlr2 r0
    shlr2 r0
    and #0xF, r0
    mov r0, r6
    stc sr, r0
    and r3, r0
    or #0xF0, r0
    ldc r0, sr
    mov.l .L_dma_running_06009A98, r0
    stc sr, r3
    mov.w .L_wpool_06009A6A, r1
    mov.b @(r0, r5), r2
    extu.b r2, r2
    mov r6, r0
    mov.l r2, @r4
    and r1, r3
    and #0xF, r0
    shll2 r0
    shll2 r0
    or r3, r0
    ldc r0, sr
    rts
    nop
.L_wpool_06009A6A:
    .2byte 0xFF0F
.L_wpool_06009A6C:
    .2byte 0x0101
    .2byte 0xFFFF
    .balign 4
.L_pool_06009A70:
    .4byte 0x25FE0000
.L_pool_06009A74:
    .4byte 0x25FE0004
.L_pool_06009A78:
    .4byte 0x25FE0008
.L_dma_end_0_06009A7C:
    .4byte dma_end_0
.L_pool_06009A80:
    .4byte .L_06009AFE
.L_dma_end_2_06009A84:
    .4byte dma_end_2
.L_dma_old_routines_06009A88:
    .4byte dma_old_routines
.L_get_interrupt_routine_06009A8C:
    .4byte get_interrupt_routine
.L_dma_old_scu_routines_06009A90:
    .4byte dma_old_scu_routines
.L_pool_06009A94:
    .4byte 0x06000314
.L_dma_running_06009A98:
    .4byte dma_running
.L_set_interrupt_routine_06009A9C:
    .4byte set_interrupt_routine
.L_pool_06009AA0:
    .4byte 0x06000310
.L_pool_06009AA4:
    .4byte 0x25FE0010
