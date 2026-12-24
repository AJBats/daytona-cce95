/* draw_other_console_panel: CCE's 060305D4-0603060B
 * Draws the 13 x 27 picture at 002C3054 over the place of the other console's car in a link. The
 * name is a guess. */
    .global draw_other_console_panel
draw_other_console_panel:
    sts.l pr, @-r15
    mov r5, r0
    mov.w .L_wpool_060306DC, r3
    mov #0x1B, r1
    mov.l .L_pool_060306E4, r2
    add #-0x8, r15
    mov.l .L_pool_060306E8, r5
    mov.w r4, @r15
    mov.w r0, @(4, r15)
    mov.l r3, @-r15
    mov.l r2, @-r15
    mov #0xD, r3
    mov.l .L_pool_060306EC, r4
    mov.l r1, @-r15
    mov.l r3, @-r15
    mov.w @(20, r15), r0
    mov.l .L_draw_picture_060306F0, r2
    mov r0, r7
    mov.w @(16, r15), r0
    extu.w r7, r7
    mov r0, r6
    extu.w r6, r6
    jsr @r2
    add #0x1, r6
    add #0x18, r15
    lds.l @r15+, pr
    rts
    nop
