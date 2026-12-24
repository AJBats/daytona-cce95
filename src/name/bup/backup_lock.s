/* backup_lock: CCE's 06040880-060408CF
 * Masks interrupts, turns the reset button off and returns the old mask; counts how often it is
 * held. */
    .global backup_lock
backup_lock:
    sts.l pr, @-r15
    stc sr, r0
    mov.w .L_wpool_0604094C, r3
    add #-0x4, r15
    shlr2 r0
    shlr2 r0
    and #0xF, r0
    mov.l r0, @r15
    stc sr, r0
    and r3, r0
    or #0xF0, r0
    ldc r0, sr
    mov.l .L_DAT_0604083C_06040950, r4
    mov.l @r4, r2
    add #0x1, r2
    mov.l r2, @r4
    dt r2
    bf .L_060408C6
    bsr backup_take_vectors
    nop
    mov.l .L_pool_06040958, r5
    mov #0x1, r4
.L_060408AC:
    mov.b @r5, r3
    extu.b r3, r3
    and r4, r3
    cmp/eq r4, r3
    bt .L_060408AC
    mov #0x1A, r3
    mov.l .L_pool_0604095C, r2
    mov.b r4, @r5
    mov.b r3, @r2
.L_060408BE:
    mov.b @r5, r0
    extu.b r0, r0
    tst r4, r0
    bf .L_060408BE
.L_060408C6:
    mov.l @r15, r0
    add #0x4, r15
    lds.l @r15+, pr
    rts
    nop
