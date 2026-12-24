/* set_nbg3_scroll: CCE's 0602CCEC-0602CCFB
 * Scrolls NBG3 to r4, r5. */
    .global set_nbg3_scroll
set_nbg3_scroll:
    mov.w .L_wpool_0602CD20, r6
    and r6, r4
    mov.l .L_pool_0602CD48, r3
    and r6, r5
    mov.l .L_pool_0602CD4C, r2
    mov.w r4, @r3
    rts
    mov.w r5, @r2
