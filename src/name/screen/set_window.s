/* set_window: CCE's 0602C898-0602C8A9
 * Sets window 0: left r4, top r5, right r6, bottom r7. */
    .global set_window
set_window:
    mov.l .L_pool_0602C990, r3
    mov.w r4, @r3
    mov.l .L_pool_0602C994, r2
    add #0x6, r3
    mov.l .L_pool_0602C998, r1
    mov.w r5, @r2
    mov.w r6, @r1
    rts
    mov.w r7, @r3
    .balign 4
.L_pool_0602C990:
    .4byte VDP2_WPSX0
.L_pool_0602C994:
    .4byte VDP2_WPSY0
.L_pool_0602C998:
    .4byte VDP2_WPEX0
