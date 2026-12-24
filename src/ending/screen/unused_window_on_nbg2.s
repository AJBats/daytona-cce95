/* unused_window_on_nbg2: CCE's 0602844C-06028463
 * Sets window 0 and lets it cut NBG2 (WCTLB 2). */
    .global unused_window_on_nbg2
unused_window_on_nbg2:
    mov.l .L_pool_06028598, r3
    mov.w r4, @r3
    mov.l .L_pool_0602859C, r2
    add #0x6, r3
    mov.l .L_pool_060285A4, r0
    mov.w r5, @r2
    mov.l .L_pool_060285A0, r1
    mov #0x2, r2
    mov.w r6, @r1
    mov.w r7, @r3
    rts
    mov.w r2, @r0
