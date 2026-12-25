/* backup_read: CCE's 06040A58-06040A89
 * The same code as the backup program's backup_read.
 * Nothing in the program leads here. */
    .global backup_read
backup_read:
    sts.l pr, @-r15
    add #-0x10, r15
    mov.l r4, @(8, r15)
    mov.l r5, @(4, r15)
    mov.l r6, @r15
    bsr backup_lock
    nop
    mov.l r0, @(12, r15)
    mov.l .L_pool_06040B74, r2
    mov.l @r2, r3
    mov.l @r15, r6
    mov.l @(20, r3), r1
    mov.l @(4, r15), r5
    mov.l @(8, r15), r4
    jsr @r1
    nop
    mov.l r0, @r15
    mov.l @(12, r15), r4
    bsr backup_unlock
    nop
    mov.l @r15, r0
    add #0x10, r15
    lds.l @r15+, pr
    rts
    nop
