/* unused_draw_filled: CCE's 0602DA52-0602DA5B
 * The same code as the race program's unused_draw_filled.
 * Nothing in the program leads here. */
    .global unused_draw_filled
unused_draw_filled:
    mov.w .L_wpool_0602DA5A, r0
    rts
    mov.w r0, @(146, gbr)
.L_wpool_0602DA58:
    .2byte 0x1005
.L_wpool_0602DA5A:
    .2byte 0x1004
