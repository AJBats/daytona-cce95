/* set_nbg3_scroll: CCE's 06028F14-06028F23
 * Scrolls NBG3 to r4, r5. */
    .global set_nbg3_scroll
set_nbg3_scroll:
    mov.w .L_wpool_06028F48, r6
    and r6, r4
    mov.l .L_pool_06028F70, r3
    and r6, r5
    mov.l .L_pool_06028F74, r2
    mov.w r4, @r3
    rts
    mov.w r5, @r2
