/* FUN_060071AE: CCE's 060071AE-060071B5 */
    .global FUN_060071AE
FUN_060071AE:
    mov #0x3, r3
    mov.l .L_pool_0600723C, r2
    rts
    mov.w r3, @r2
