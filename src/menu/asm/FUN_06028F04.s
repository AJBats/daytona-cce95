/* FUN_06028F04: CCE's 06028F04-06028F13 */
    .global FUN_06028F04
FUN_06028F04:
    mov.w .L_wpool_06028F48, r6
    and r6, r4
    mov.l .L_pool_06028F68, r3
    and r6, r5
    mov.l .L_pool_06028F6C, r2
    mov.w r4, @r3
    rts
    mov.w r5, @r2
