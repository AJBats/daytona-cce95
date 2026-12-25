/* unused_setup_window: CCE's 0602B760-0602B777
 * Sets window 0 and lets it cut the layers (WCTLA). */
    .global unused_setup_window
unused_setup_window:
    mov.l .L_pool_0602B870, r3
    mov.w r4, @r3
    mov.l .L_pool_0602B874, r2
    add #0x6, r3
    mov.l .L_pool_0602B87C, r0
    mov.w r5, @r2
    mov.l .L_pool_0602B878, r1
    mov #0x3, r2
    mov.w r6, @r1
    mov.w r7, @r3
    rts
    mov.w r2, @r0
