/* backup_set_date: CCE's 06057C60-06057C9F
 * BUP_SetDate: packs a date. */
    .global backup_set_date
backup_set_date:
    sts.l pr, @-r15
    add #-0x8, r15
    mov.l r4, @r15
    bsr backup_lock
    nop
    mov.l r0, @(4, r15)
    mov.l .L_pool_06057C8C, r2
    mov.l @r2, r3
    mov.l @r15, r4
    mov.l @(40, r3), r1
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
.L_06057C88:
    nop
    .2byte 0xFFFF
    .balign 4
.L_pool_06057C8C:
    .4byte BUP_VECTORS
    .ascii "BUP Version 1.21"
