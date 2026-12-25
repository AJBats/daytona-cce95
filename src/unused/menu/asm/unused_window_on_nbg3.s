/* unused_window_on_nbg3: CCE's 06028AEA-06028B01
 * Nothing in the program leads here. */
    .global unused_window_on_nbg3
unused_window_on_nbg3:
    mov.l .L_pool_06028BB8, r2
    mov.l .L_pool_06028BBC, r3
    mov.w r4, @r2
    mov.w r5, @r3
    add #0x6, r2
    mov.l .L_pool_06028BC8, r0
    mov.l .L_pool_06028BC0, r1
    mov.w .L_wpool_06028BB0, r3
    mov.w r6, @r1
    mov.w r7, @r2
    rts
    mov.w r3, @r0
