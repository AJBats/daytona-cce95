/* dma_start: CCE's 0600998C-06009A37
 * Starts the SCU's DMA on channel r4 and takes its end interrupt. */
    .global dma_start
dma_start:
    mov.l r14, @-r15
    stc sr, r0
    mov.w .L_wpool_06009A6A, r3
    shlr2 r0
    mov.l r13, @-r15
    shlr2 r0
    mov.l r12, @-r15
    mov r4, r13
    mov.l r8, @-r15
    and #0xF, r0
    sts.l pr, @-r15
    add #-0x8, r15
    mov.l r0, @r15
    stc sr, r0
    and r3, r0
    or #0xF0, r0
    ldc r0, sr
    mov r13, r0
    cmp/eq #0x0, r0
    bt .L_060099C0
    cmp/eq #0x1, r0
    bt .L_060099C6
    cmp/eq #0x2, r0
    bt .L_060099CC
    bra .L_060099D0
    nop
.L_060099C0:
    mov.l .L_dma_end_0_06009A7C, r12
    bra .L_060099D0
    mov #0x4B, r14
.L_060099C6:
    mov.l .L_pool_06009A80, r12
    bra .L_060099D0
    mov #0x4A, r14
.L_060099CC:
    mov.l .L_dma_end_2_06009A84, r12
    mov #0x49, r14
.L_060099D0:
    mov.l .L_dma_old_routines_06009A88, r8
    mov r13, r3
    mov.l .L_get_interrupt_routine_06009A8C, r2
    shll2 r3
    mov.l r3, @(4, r15)
    add r3, r8
    jsr @r2
    mov r14, r4
    mov.l r0, @r8
    mov.l .L_dma_old_scu_routines_06009A90, r3
    mov.l @(4, r15), r2
    add r3, r2
    mov.l .L_pool_06009A94, r0
    mov r2, r8
    mov.l @r0, r1
    jsr @r1
    mov r14, r4
    mov #0x1, r3
    mov.l .L_set_interrupt_routine_06009A9C, r2
    mov r12, r5
    mov.l r0, @r8
    mov.l .L_dma_running_06009A98, r0
    mov.b r3, @(r0, r13)
    jsr @r2
    mov r14, r4
    mov #0x0, r5
    mov.l .L_pool_06009AA0, r2
    mov.l @r2, r3
    jsr @r3
    mov r14, r4
    mov.l .L_pool_06009AA4, r0
    shll2 r13
    mov.w .L_wpool_06009A6C, r3
    shll2 r13
    mov.w .L_wpool_06009A6A, r1
    shll r13
    mov.l r3, @(r0, r13)
    stc sr, r2
    mov.l @r15, r0
    and r1, r2
    and #0xF, r0
    shll2 r0
    shll2 r0
    or r2, r0
    ldc r0, sr
    add #0x8, r15
    lds.l @r15+, pr
    mov.l @r15+, r8
    mov.l @r15+, r12
    mov.l @r15+, r13
    rts
    mov.l @r15+, r14
