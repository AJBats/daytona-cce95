/* unused_draw_filled: CCE's 0602AB0E-0602AB17
 * The same code as the race program's unused_draw_filled.
 * Nothing in the program leads here. */
    .global unused_draw_filled
unused_draw_filled:
    mov.w .L_wpool_0602AB16, r0
    rts
    mov.w r0, @(146, gbr)
.L_wpool_0602AB14:
    .2byte 0x1005
.L_wpool_0602AB16:
    .2byte 0x1004
