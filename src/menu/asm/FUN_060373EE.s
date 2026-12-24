/* FUN_060373EE: CCE's 060373EE-06037405 */
    .global FUN_060373EE
FUN_060373EE:
    sts.l pr, @-r15
    mov.l .L_pool_060374F4, r3
    jsr @r3
    nop
    mov.l .L_pool_060374F8, r2
    jsr @r2
    nop
    mov.l .L_pool_060374DC, r2
    mov #0x0, r3
    lds.l @r15+, pr
    rts
    mov.w r3, @r2
