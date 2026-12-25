/* unused_window_on_nbg2: CCE's 0602B78A-0602B7A1
 * Nothing in the program leads here. */
    .global unused_window_on_nbg2
unused_window_on_nbg2:
    mov.l .L_pool_0602B870, r2
    mov.l .L_pool_0602B874, r3
    mov.w r4, @r2
    mov.w r5, @r3
    add #0x6, r2
    mov.l .L_pool_0602B880, r0
    mov #0x2, r3
    mov.l .L_pool_0602B878, r1
    mov.w r6, @r1
    mov.w r7, @r2
    rts
    mov.w r3, @r0
