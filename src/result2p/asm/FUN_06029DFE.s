/* FUN_06029DFE: CCE's 06029DFE-06029E0D
 * Nothing in the program leads here. */
    .global FUN_06029DFE
FUN_06029DFE:
    mov.w .L_wpool_06029E22, r6
    mov.l .L_pool_06029E38, r3
    and r6, r5
    mov.l .L_pool_06029E3C, r2
    and r6, r4
    mov.w r4, @r3
    rts
    mov.w r5, @r2
