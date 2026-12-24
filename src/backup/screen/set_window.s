/* set_window: CCE's 0602B778-0602B789
 * Sets window 0: left r4, top r5, right r6, bottom r7. */
    .global set_window
set_window:
    mov.l .L_pool_0602B870, r3
    mov.w r4, @r3
    mov.l .L_pool_0602B874, r2
    add #0x6, r3
    mov.l .L_pool_0602B878, r1
    mov.w r5, @r2
    mov.w r6, @r1
    rts
    mov.w r7, @r3
