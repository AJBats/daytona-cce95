/* backup_lock: CCE's 06057998-060579E7
 * Masks interrupts, turns the reset button off and returns the old mask; counts how often it is
 * held. */
    .global backup_lock
backup_lock:
    sts.l pr, @-r15
    stc sr, r0
    mov.w .L_wpool_06057A64, r3
    add #-0x4, r15
    shlr2 r0
    shlr2 r0
    and #0xF, r0
    mov.l r0, @r15
    stc sr, r0
    and r3, r0
    or #0xF0, r0
    ldc r0, sr
    mov.l .L_DAT_06057954_06057A68, r4
    mov.l @r4, r2
    add #0x1, r2
    mov.l r2, @r4
    dt r2
    bf .L_060579DE
    bsr backup_take_vectors
    nop
    mov.l .L_pool_06057A70, r5
    mov #0x1, r4
.L_060579C4:
    mov.b @r5, r3
    extu.b r3, r3
    and r4, r3
    cmp/eq r4, r3
    bt .L_060579C4
    mov #0x1A, r3
    mov.l .L_pool_06057A74, r2
    mov.b r4, @r5
    mov.b r3, @r2
.L_060579D6:
    mov.b @r5, r0
    extu.b r0, r0
    tst r4, r0
    bf .L_060579D6
.L_060579DE:
    mov.l @r15, r0
    add #0x4, r15
    lds.l @r15+, pr
    rts
    nop
