/* backup_dir: CCE's 06040AB8-06040AF1
 * The same code as the backup program's backup_dir.
 * Nothing in the program leads here. */
    .global backup_dir
backup_dir:
    sts.l pr, @-r15
    mov r6, r0
    add #-0x14, r15
    mov.l r4, @(8, r15)
    mov.l r5, @(12, r15)
    mov.w r0, @(4, r15)
    mov.l r7, @r15
    bsr backup_lock
    nop
    mov.l r0, @(16, r15)
    mov.l .L_pool_06040B74, r2
    mov.l @r2, r3
    mov.l @r15, r7
    mov.l @(28, r3), r1
    mov.w @(4, r15), r0
    mov r0, r6
    mov.l @(12, r15), r5
    mov.l @(8, r15), r4
    jsr @r1
    nop
    mov.l r0, @r15
    mov.l @(16, r15), r4
    bsr backup_unlock
    nop
    mov.l @r15, r0
    add #0x14, r15
    lds.l @r15+, pr
    rts
    nop
