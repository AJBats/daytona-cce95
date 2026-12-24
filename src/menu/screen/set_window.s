/* set_window: CCE's 06028AC0-06028AD1
 * Sets window 0: left r4, top r5, right r6, bottom r7. */
    .global set_window
set_window:
    mov.l .L_pool_06028BB8, r3
    mov.w r4, @r3
    mov.l .L_pool_06028BBC, r2
    add #0x6, r3
    mov.l .L_pool_06028BC0, r1
    mov.w r5, @r2
    mov.w r6, @r1
    rts
    mov.w r7, @r3
