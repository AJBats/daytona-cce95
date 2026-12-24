/* start_slave: CCE's 060073AC-060073F3
 * Turns the slave CPU off and on by the SMPC and gives it slave_loop to run. */
    .global start_slave
start_slave:
    mov.l r14, @-r15
    sts.l pr, @-r15
    mov.l .L_wait_vblank_out_06007420, r3
    jsr @r3
    nop
    mov #0x1, r14
    mov.l .L_pool_06007424, r4
.L_060073BA:
    mov.b @r4, r3
    extu.b r3, r3
    and r14, r3
    cmp/eq r14, r3
    bt .L_060073BA
    mov.b r14, @r4
    mov #0x3, r3
    mov.l .L_pool_06007428, r2
    mov.b r3, @r2
.L_060073CC:
    mov.b @r4, r0
    extu.b r0, r0
    tst r14, r0
    bf .L_060073CC
    mov.l .L_wait_vblank_out_06007420, r3
    jsr @r3
    nop
    mov.w .L_wpool_06007416, r2
    ldc r2, sr
    mov #0x0, r4
    mov.w .L_wpool_06007418, r3
    mov.w r4, @r3
    mov.w .L_wpool_0600741A, r1
    mov.w r4, @r1
    mov.w .L_wpool_0600741C, r2
    mov.b r14, @r2
    lds.l @r15+, pr
    mov.l .L_start_slave_loop_0600742C, r3
    jmp @r3
    mov.l @r15+, r14
