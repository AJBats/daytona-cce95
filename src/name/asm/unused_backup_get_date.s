/* unused_backup_get_date: CCE's 06040B24-06040B47
 * The same code as the backup program's unused_backup_get_date.
 * Nothing in the program leads here. */
    .global unused_backup_get_date
unused_backup_get_date:
    sts.l pr, @-r15
    add #-0xC, r15
    mov.l r4, @r15
    mov.l r5, @(4, r15)
    bsr backup_lock
    nop
    mov.l r0, @(8, r15)
    mov.l .L_pool_06040B74, r2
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
