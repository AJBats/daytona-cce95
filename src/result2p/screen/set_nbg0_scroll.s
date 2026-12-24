/* set_nbg0_scroll: CCE's 06029DE4-06029DF3
 * Scrolls NBG0 to r4, r5. Nothing in the program leads here. */
    .global set_nbg0_scroll
set_nbg0_scroll:
    mov.w .L_wpool_06029E22, r6
    and r6, r4
    mov.l .L_pool_06029E28, r3
    and r6, r5
    mov.l .L_pool_06029E2C, r2
    mov.w r4, @r3
    rts
    mov.w r5, @r2
