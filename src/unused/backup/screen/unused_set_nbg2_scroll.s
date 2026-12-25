/* unused_set_nbg2_scroll: CCE's 0602BBBC-0602BBCB
 * Scrolls NBG2 to r4, r5. */
    .global unused_set_nbg2_scroll
unused_set_nbg2_scroll:
    mov.w .L_wpool_0602BC00, r6
    and r6, r4
    mov.l .L_pool_0602BC20, r3
    and r6, r5
    mov.l .L_pool_0602BC24, r2
    mov.w r4, @r3
    rts
    mov.w r5, @r2
