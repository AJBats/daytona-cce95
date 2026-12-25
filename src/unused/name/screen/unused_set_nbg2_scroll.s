/* unused_set_nbg2_scroll: CCE's 0602CCDC-0602CCEB
 * Scrolls NBG2 to r4, r5. */
    .global unused_set_nbg2_scroll
unused_set_nbg2_scroll:
    mov.w .L_wpool_0602CD20, r6
    and r6, r4
    mov.l .L_pool_0602CD40, r3
    and r6, r5
    mov.l .L_pool_0602CD44, r2
    mov.w r4, @r3
    rts
    mov.w r5, @r2
