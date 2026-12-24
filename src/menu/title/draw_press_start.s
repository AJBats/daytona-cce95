/* draw_press_start: CCE's 06028720-06028745
 * Draws the 30 x 4 picture at 002421DC at row 2A, column A in palette 10. It is the PRESS START
 * line (our menu_title change works on it). */
    .global draw_press_start
draw_press_start:
    sts.l pr, @-r15
    mov #0x10, r3
    mov.l .L_pool_060287C0, r2
    mov #0x4, r1
    mov.l .L_pool_060287C4, r5
    mov #0x2A, r7
    mov.l .L_pool_060287C8, r4
    mov.l r3, @-r15
    mov.l r2, @-r15
    mov #0x1E, r3
    mov.l r1, @-r15
    mov.l r3, @-r15
    mov.l .L_draw_picture_060287CC, r2
    jsr @r2
    mov #0xA, r6
    add #0x10, r15
    lds.l @r15+, pr
    rts
    nop
