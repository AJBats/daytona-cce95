/* FUN_06028F14: CCE's 06028F14-06028F23 */
    .global FUN_06028F14
FUN_06028F14:
    mov.w .L_wpool_06028F48, r6
    and r6, r4
    mov.l .L_pool_06028F70, r3
    and r6, r5
    mov.l .L_pool_06028F74, r2
    mov.w r4, @r3
    rts
    mov.w r5, @r2
