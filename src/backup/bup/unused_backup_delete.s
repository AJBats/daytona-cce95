/* unused_backup_delete: CCE's 0603ED96-0603EDC3
 * BUP_Delete. */
    .global unused_backup_delete
unused_backup_delete:
    sts.l pr, @-r15
    add #-0xC, r15
    mov.l r4, @(4, r15)
    mov.l r5, @r15
    bsr backup_lock
    nop
    mov.l r0, @(8, r15)
    mov.l .L_pool_0603EE80, r2
    mov.l @r2, r3
    mov.l @r15, r5
    mov.l @(24, r3), r1
    mov.l @(4, r15), r4
    jsr @r1
    nop
    mov.l r0, @r15
    mov.l @(8, r15), r4
    bsr backup_unlock
    nop
    mov.l @r15, r0
    add #0xC, r15
    lds.l @r15+, pr
    rts
    nop
