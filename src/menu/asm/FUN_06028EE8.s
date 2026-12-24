/* FUN_06028EE8: CCE's 06028EE8-06028EF7 */
    .global FUN_06028EE8
FUN_06028EE8:
    mov.w .L_wpool_06028F48, r6
    and r6, r4
    mov.l .L_pool_06028F5C, r3
    and r6, r5
    mov.l .L_pool_06028F60, r2
    mov.w r4, @r3
    rts
    mov.w r5, @r2
