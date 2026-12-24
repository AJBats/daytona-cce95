/* set_nbg1_scroll_y: CCE's 06028EF8-06028F03
 * Scrolls NBG1 up or down to r5; it leaves the sideways scroll alone. */
    .global set_nbg1_scroll_y
set_nbg1_scroll_y:
    mov.w .L_wpool_06028F48, r7
    mov.l .L_pool_06028F64, r6
    and r7, r4
    and r7, r5
    rts
    mov.w r5, @r6
