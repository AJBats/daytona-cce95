/* copy_cpu_dma_start: CCE's 0600D80C-0600D90D
 * Copies by the CPU's DMA, channel r4. */
    .global copy_cpu_dma_start
copy_cpu_dma_start:
    mov.l r14, @-r15
    mov #0x60, r0
    mov.l r13, @-r15
    mov.l r12, @-r15
    mov.l r11, @-r15
    mov r4, r11
    mov.l r10, @-r15
    mov r5, r10
    mov.l r9, @-r15
    mov.l r8, @-r15
    sts.l pr, @-r15
    add #-0x3C, r15
    mov.l r7, @r15
    mov.l @(r0, r15), r12
    mov r12, r13
    shlr2 r13
    mov.l r13, @(4, r15)
    cmp/pl r13
    bf/s .L_0600D8D4
    mov r6, r8
    mov.l .L_cpu_dma_off_0600D8A4, r2
    jsr @r2
    mov r11, r4
    mov #0x0, r14
    mov.l r14, @(48, r15)
    mov #0x1, r9
    mov.l r9, @(52, r15)
    mov #0xF, r3
    mov.l r3, @(56, r15)
    mov r15, r4
    mov.l .L_cpu_dma_set_all_0600D8A8, r3
    add #0x30, r4
    jsr @r3
    nop
    mov.l @r15, r2
    cmp/pl r8
    mov.l r2, @(8, r15)
    mov.l r10, @(12, r15)
    mov.l @(4, r15), r3
    mov.l r3, @(16, r15)
    bf/s .L_0600D866
    mov #0x2, r4
    mov.l r9, @(20, r15)
    bra .L_0600D872
    nop
.L_0600D866:
    cmp/pz r8
    bt .L_0600D870
    mov.l r4, @(20, r15)
    bra .L_0600D872
    nop
.L_0600D870:
    mov.l r14, @(20, r15)
.L_0600D872:
    mov #0x5C, r0
    mov.l @(r0, r15), r3
    cmp/pl r3
    bf .L_0600D880
    mov.l r9, @(24, r15)
    bra .L_0600D8AE
    nop
.L_0600D880:
    mov #0x5C, r0
    mov.l @(r0, r15), r2
    cmp/pz r2
    bt .L_0600D8AC
    mov.l r4, @(24, r15)
    bra .L_0600D8AE
    nop
    .2byte 0xFFFF
    .balign 4
.L_dma_copying_0600D890:
    .4byte dma_copying
.L_dma_setup_0600D894:
    .4byte dma_setup
.L_dma_start_0600D898:
    .4byte dma_start
.L_cache_forget_0600D89C:
    .4byte cache_forget
.L_dma_busy_0600D8A0:
    .4byte dma_busy
.L_cpu_dma_off_0600D8A4:
    .4byte cpu_dma_off
.L_cpu_dma_set_all_0600D8A8:
    .4byte cpu_dma_set_all
.L_0600D8AC:
    mov.l r14, @(24, r15)
.L_0600D8AE:
    mov r15, r4
    mov.w .L_wpool_0600D9E0, r3
    add #0x8, r4
    mov.w .L_wpool_0600D9E2, r2
    mov.l r3, @(28, r15)
    mov.l r2, @(32, r15)
    mov.l r14, @(36, r15)
    mov.w .L_wpool_0600D9E4, r3
    mov.l r3, @(44, r15)
    mov.l .L_cpu_dma_setup_0600D9E8, r3
    jsr @r3
    mov r11, r5
    mov.l .L_cpu_dma_on_0600D9EC, r2
    jsr @r2
    mov r11, r4
    mov.l .L_cache_forget_0600D9F0, r3
    mov r12, r5
    jsr @r3
    mov r10, r4
.L_0600D8D4:
    mov.l .L_cpu_dma_rest_0600D9F4, r2
    mov #0x3, r3
    mul.l r13, r8
    mov #0x5C, r0
    and r3, r12
    mov r2, r1
    mov.l r12, @r2
    sts macl, r8
    shll2 r8
    add r10, r8
    mov.l r8, @(8, r1)
    mov r1, r3
    mov.l @(r0, r15), r2
    mul.l r13, r2
    mov.l @r15, r1
    sts macl, r13
    shll2 r13
    add r1, r13
    mov.l r13, @(4, r3)
    add #0x3C, r15
    lds.l @r15+, pr
    mov.l @r15+, r8
    mov.l @r15+, r9
    mov.l @r15+, r10
    mov.l @r15+, r11
    mov.l @r15+, r12
    mov.l @r15+, r13
    rts
    mov.l @r15+, r14
