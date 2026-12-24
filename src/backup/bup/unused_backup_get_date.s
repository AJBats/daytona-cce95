/* unused_backup_get_date: CCE's 0603EE30-0603EE53
 * BUP_GetDate. */
    .global unused_backup_get_date
unused_backup_get_date:
    sts.l pr, @-r15
    add #-0xC, r15
    mov.l r4, @r15
    mov.l r5, @(4, r15)
    bsr backup_lock
    nop
    mov.l r0, @(8, r15)
    mov.l .L_pool_0603EE80, r2
    mov.l @(4, r15), r5
    mov.l @r2, r3
    mov.l @r15, r4
    mov.l @(36, r3), r1
    jsr @r1
    nop
    mov.l @(8, r15), r4
    add #0xC, r15
    bra backup_unlock
    lds.l @r15+, pr
