/* unused_set_nbg3_scroll: CCE's 0602BBCC-0602BBDB
 * Scrolls NBG3 to r4, r5. */
    .global unused_set_nbg3_scroll
unused_set_nbg3_scroll:
    mov.w .L_wpool_0602BC00, r6
    and r6, r4
    mov.l .L_pool_0602BC28, r3
    and r6, r5
    mov.l .L_pool_0602BC2C, r2
    mov.w r4, @r3
    rts
    mov.w r5, @r2
