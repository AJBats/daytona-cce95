/* FUN_06057C3C: CCE's 06057C3C-06057C5F
 * Nothing in the program leads here. */
    .global FUN_06057C3C
FUN_06057C3C:
    sts.l pr, @-r15
    add #-0xC, r15
    mov.l r4, @r15
    mov.l r5, @(4, r15)
    bsr backup_lock
    nop
    mov.l r0, @(8, r15)
    mov.l .L_pool_06057C8C, r2
    mov.l @(4, r15), r5
    mov.l @r2, r3
FUN_06057C50:
    mov.l @r15, r4
    mov.l @(36, r3), r1
    jsr @r1
    nop
    mov.l @(8, r15), r4
    add #0xC, r15
    bra backup_unlock
    lds.l @r15+, pr
