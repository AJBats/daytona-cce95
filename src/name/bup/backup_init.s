/* backup_init: CCE's 06040840-0604087F
 * The BIOS backup library's BUP_Init, between backup_lock and backup_unlock. */
    .global backup_init
backup_init:
    sts.l pr, @-r15
    mov #0x0, r3
    mov.l .L_backup_locks_06040950, r2
    add #-0x10, r15
    mov.l r4, @(4, r15)
    mov.l r5, @(8, r15)
    mov.l r6, @r15
    bsr backup_lock
    mov.l r3, @r2
    mov.l r0, @(12, r15)
    mov.l .L_pool_06040954, r2
    mov.l @r2, r3
    mov.l @r15, r6
    mov.l @(8, r15), r5
    mov.l @(4, r15), r4
    jsr @r3
    nop
    mov.l @(12, r15), r4
    bsr backup_unlock
    nop
    bsr backup_has_floppy
    nop
    tst r0, r0
    bt .L_06040878
    mov.l @r15, r3
    mov #0x3, r2
    add #0x8, r3
    mov.w r2, @r3
.L_06040878:
    add #0x10, r15
    lds.l @r15+, pr
    rts
    nop
