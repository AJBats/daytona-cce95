/* FUN_06028EF8: CCE's 06028EF8-06028F03 */
    .global FUN_06028EF8
FUN_06028EF8:
    mov.w .L_wpool_06028F48, r7
    mov.l .L_pool_06028F64, r6
    and r7, r4
    and r7, r5
    rts
    mov.w r5, @r6
