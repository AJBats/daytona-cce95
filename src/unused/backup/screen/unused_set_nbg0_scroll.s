/* unused_set_nbg0_scroll: CCE's 0602BBA0-0602BBAF
 * Scrolls NBG0 to r4, r5. */
    .global unused_set_nbg0_scroll
unused_set_nbg0_scroll:
    mov.w .L_wpool_0602BC00, r6
    and r6, r4
    mov.l .L_pool_0602BC14, r3
    and r6, r5
    mov.l .L_pool_0602BC18, r2
    mov.w r4, @r3
    rts
    mov.w r5, @r2
