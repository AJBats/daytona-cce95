/* backup_delete: CCE's 06040A8A-06040AB7
 * Nothing in the program leads here. */
    .global backup_delete
backup_delete:
    sts.l pr, @-r15
    add #-0xC, r15
    mov.l r4, @(4, r15)
    mov.l r5, @r15
    bsr backup_lock
    nop
    mov.l r0, @(8, r15)
    mov.l .L_pool_06040B74, r2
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
