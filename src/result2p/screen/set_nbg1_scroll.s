/* set_nbg1_scroll: CCE's 06029DF4-06029DFD
 * Scrolls NBG1 to r4, r5, 16.16. */
    .global set_nbg1_scroll
set_nbg1_scroll:
    mov.l .L_pool_06029E30, r3
    mov.l r4, @r3
    mov.l .L_pool_06029E34, r2
    rts
    mov.l r5, @r2
