/* unused_set_nbg2_scroll: CCE's 06028574-06028583
 * Scrolls NBG2 to r4, r5. */
    .global unused_set_nbg2_scroll
unused_set_nbg2_scroll:
    mov.w .L_wpool_06028596, r6
    and r6, r4
    mov.l .L_pool_060285D8, r3
    and r6, r5
    mov.l .L_pool_060285DC, r2
    mov.w r4, @r3
    rts
    mov.w r5, @r2
