/* set_nbg1_scroll: CCE's 06028564-06028573
 * Scrolls NBG1 to r4, r5. */
    .global set_nbg1_scroll
set_nbg1_scroll:
    mov.w .L_wpool_06028596, r6
    and r6, r4
    mov.l .L_pool_060285D0, r3
    and r6, r5
    mov.l .L_pool_060285D4, r2
    mov.w r4, @r3
    rts
    mov.w r5, @r2
