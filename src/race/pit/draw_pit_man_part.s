/* draw_pit_man_part: CCE's 06043F10-06043F23
 * Draws a part of a pit man. */
    .global draw_pit_man_part
draw_pit_man_part:
    mov r0, r1
    mova .L_pool_06043F70, r0
    shll2 r1
    mov.l @(r0, r1), r0
    mov.l .L_draw_model_06043F20, r3
    jmp @r3
    mov.l @r0, r5
.L_wpool_06043F1E:
    .2byte 0x0000
    .balign 4
.L_draw_model_06043F20:
    .4byte draw_model
