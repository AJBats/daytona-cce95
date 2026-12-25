/* dma_end_2: CCE's 06009B54-06009BD7
 * The interrupt when DMA channel 2 ends. */
    .global dma_end_2
dma_end_2:
    sts.l pr, @-r15
    stc sr, r0
    mov.w .L_wpool_06009BAA, r3
    add #-0x8, r15
    shlr2 r0
    shlr2 r0
    and #0xF, r0
    mov.l r0, @r15
    stc sr, r0
    and r3, r0
    or #0xF0, r0
    ldc r0, sr
    mov.l .L_dma_running_2_06009BCC, r2
    mov #0x0, r3
    mov.l .L_dma_old_routine_2_06009BD0, r5
    mov.l r2, @(4, r15)
    mov.b r3, @r2
    mov.l @r5, r5
    mov.l .L_set_interrupt_routine_06009BB4, r2
    jsr @r2
    mov #0x49, r4
    mov.l .L_pool_06009BB8, r2
    mov.l .L_dma_old_scu_routine_2_06009BD4, r5
    mov.l @r2, r3
    mov.l @r5, r5
    jsr @r3
    mov #0x49, r4
    mov #0x0, r2
    mov.w .L_wpool_06009BAA, r1
    mov.l @(4, r15), r3
    mov.b r2, @r3
    stc sr, r3
    mov.l @r15, r0
    and r1, r3
    and #0xF, r0
    shll2 r0
    shll2 r0
    or r3, r0
    ldc r0, sr
    add #0x8, r15
    lds.l @r15+, pr
    rts
    nop
.L_wpool_06009BAA:
    .2byte 0xFF0F
    .balign 4
.L_dma_running_06009BAC:
    .4byte dma_running
.L_dma_old_routines_06009BB0:
    .4byte dma_old_routines
.L_set_interrupt_routine_06009BB4:
    .4byte set_interrupt_routine
.L_pool_06009BB8:
    .4byte SYS_SETSINT
.L_dma_old_scu_routines_06009BBC:
    .4byte dma_old_scu_routines
.L_dma_running_1_06009BC0:
    .4byte dma_running_1
.L_dma_old_routine_1_06009BC4:
    .4byte dma_old_routine_1
.L_dma_old_scu_routine_1_06009BC8:
    .4byte dma_old_scu_routine_1
.L_dma_running_2_06009BCC:
    .4byte dma_running_2
.L_dma_old_routine_2_06009BD0:
    .4byte dma_old_routine_2
.L_dma_old_scu_routine_2_06009BD4:
    .4byte dma_old_scu_routine_2
