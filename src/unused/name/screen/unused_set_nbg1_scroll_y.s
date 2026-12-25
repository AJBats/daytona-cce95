/* unused_set_nbg1_scroll_y: CCE's 0602CCD0-0602CCDB
 * Scrolls NBG1 up or down to r5; it leaves the sideways scroll alone. */
    .global unused_set_nbg1_scroll_y
unused_set_nbg1_scroll_y:
    mov.w .L_wpool_0602CD20, r7
    mov.l .L_pool_0602CD3C, r6
    and r7, r4
    and r7, r5
    rts
    mov.w r5, @r6
