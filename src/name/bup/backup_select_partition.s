/* backup_select_partition: CCE's 06040998-060409C5
 * BUP_SelPart. */
    .global backup_select_partition
backup_select_partition:
    sts.l pr, @-r15
    add #-0xC, r15
    mov.l r4, @(4, r15)
    mov.w r5, @r15
    bsr backup_lock
    nop
    mov.l r0, @(8, r15)
    mov.l .L_pool_06040B74, r2
    mov.w @r15, r5
    mov.l @r2, r3
    mov.l @(4, r15), r4
    mov.l @(4, r3), r1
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
