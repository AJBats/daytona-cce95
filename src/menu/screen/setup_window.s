/* setup_window: CCE's 06028AA8-06028ABF
 * Sets window 0 and lets it cut the layers (WCTLA). */
    .global setup_window
setup_window:
    mov.l .L_pool_06028BB8, r3
    mov.w r4, @r3
    mov.l .L_pool_06028BBC, r2
    add #0x6, r3
    mov.l .L_pool_06028BC4, r0
    mov.w r5, @r2
    mov.l .L_pool_06028BC0, r1
    mov #0x3, r2
    mov.w r6, @r1
    mov.w r7, @r3
    rts
    mov.w r2, @r0
