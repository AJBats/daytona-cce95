/* unused_window_on_nbg3: CCE's 06028464-0602847B
 * Sets window 0 and lets it cut NBG3 (WCTLB 300h). */
    .global unused_window_on_nbg3
unused_window_on_nbg3:
    mov.l .L_pool_06028598, r3
    mov.w r4, @r3
    mov.l .L_pool_0602859C, r2
    add #0x6, r3
    mov.l .L_pool_060285A4, r0
    mov.w r5, @r2
    mov.l .L_pool_060285A0, r1
    mov.w r6, @r1
    mov.w r7, @r3
    mov.w .L_wpool_06028594, r2
    rts
    mov.w r2, @r0
