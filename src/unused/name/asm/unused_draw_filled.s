/* unused_draw_filled: CCE's 060337EA-060337F3
 * The same code as the race program's unused_draw_filled.
 * Nothing in the program leads here. */
    .global unused_draw_filled
unused_draw_filled:
    mov.w .L_wpool_060337F2, r0
    rts
    mov.w r0, @(146, gbr)
.L_wpool_060337F0:
    .2byte 0x1005
.L_wpool_060337F2:
    .2byte 0x1004
