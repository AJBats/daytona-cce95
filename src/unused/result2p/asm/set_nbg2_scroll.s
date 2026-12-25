/* set_nbg2_scroll: CCE's 06029DFE-06029E0D
 * The same code as the menu program's set_nbg2_scroll.
 * Nothing in the program leads here. */
    .global set_nbg2_scroll
set_nbg2_scroll:
    mov.w .L_wpool_06029E22, r6
    mov.l .L_pool_06029E38, r3
    and r6, r5
    mov.l .L_pool_06029E3C, r2
    and r6, r4
    mov.w r4, @r3
    rts
    mov.w r5, @r2
