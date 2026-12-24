/* cut_to_screen: CCE's 06034F5C-06034FB3
 * Cuts a polygon at the four edges of the screen and makes VDP1 commands of what is left. Not a
 * function: a piece of FUN_06034BE0. */
    .global cut_to_screen
cut_to_screen:
    sts.l pr, @-r15
    mov.l r8, @-r15
    mov.l r10, @-r15
    mov.l r11, @-r15
    mov.l r12, @-r15
    mov.l r13, @-r15
    mov r9, r0
    mov.l r0, @(164, gbr)
    bsr cut_list_begin
    mov #0x4, r0
    mov.l @(24, gbr), r0
    exts.w r0, r9
    swap.w r0, r0
    exts.w r0, r8
    bsr cut_top_bottom
    nop
    mov.b @(153, gbr), r0
    tst r0, r0
    bt .L_06034FA0
    bsr cut_left_right
    nop
    mov.b @(154, gbr), r0
    tst r0, r0
    bt .L_06034FA0
    bsr cut_polygon_commands
    nop
    mov.l @r15+, r13
    mov.l @r15+, r12
    mov.l @r15+, r11
    mov.l @r15+, r10
    mov.l @r15+, r8
    lds.l @r15+, pr
    rts
    nop
.L_06034FA0:
    mov.l @r15+, r13
    mov.l @r15+, r12
    mov.l @r15+, r11
    mov.l @r15+, r10
    mov.l @r15+, r8
    add #0x4, r15
    lds.l @r15+, pr
    rts
    nop
    nop
