/* backup_unlock: CCE's 060579E8-06057A35
 * Gives one backup_lock back; r4 is the old mask. */
    .global backup_unlock
backup_unlock:
    sts.l pr, @-r15
    add #-0x4, r15
    mov.l r4, @r15
    mov.l .L_backup_locks_06057A68, r4
    mov.l @r4, r3
    add #-0x1, r3
    tst r3, r3
    bf/s .L_06057A1C
    mov.l r3, @r4
    mov #0x1, r4
    mov.l .L_pool_06057A70, r5
.L_060579FE:
    mov.b @r5, r2
    extu.b r2, r2
    and r4, r2
    cmp/eq r4, r2
    bt .L_060579FE
    mov.b r4, @r5
    mov #0x19, r2
    mov.l .L_pool_06057A74, r3
    mov.b r2, @r3
.L_06057A10:
    mov.b @r5, r0
    extu.b r0, r0
    tst r4, r0
    bf .L_06057A10
    bsr backup_give_vectors
    nop
.L_06057A1C:
    mov.l @r15, r0
    stc sr, r2
    mov.w .L_wpool_06057A64, r3
    and #0xF, r0
    shll2 r0
    shll2 r0
    and r3, r2
    or r2, r0
    ldc r0, sr
    add #0x4, r15
    lds.l @r15+, pr
    rts
    nop
