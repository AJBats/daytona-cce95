/* backup_format: CCE's 060409C6-060409EF
 * The same code as the backup program's backup_format.
 * Nothing in the program leads here. */
    .global backup_format
backup_format:
    sts.l pr, @-r15
    add #-0x8, r15
    mov.l r4, @r15
    bsr backup_lock
    nop
    mov.l r0, @(4, r15)
    mov.l .L_pool_06040B74, r2
    mov.l @r15, r4
    mov.l @r2, r3
    mov.l @(8, r3), r1
    jsr @r1
    nop
    mov.l r0, @r15
    mov.l @(4, r15), r4
    bsr backup_unlock
    nop
    mov.l @r15, r0
    add #0x8, r15
    lds.l @r15+, pr
    rts
    nop
