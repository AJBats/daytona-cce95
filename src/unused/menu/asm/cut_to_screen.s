/* cut_to_screen: CCE's 06039C04-06039C5B
 * The same code as the name program's cut_to_screen.
 * Not a function: a piece of FUN_06039888. Nothing in the program leads here. */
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
    bsr unused_cut_list_begin
    mov #0x4, r0
    mov.l @(24, gbr), r0
    exts.w r0, r9
    swap.w r0, r0
    exts.w r0, r8
    bsr unused_cut_top_bottom
    nop
    mov.b @(153, gbr), r0
    tst r0, r0
    bt .L_06039C48
    bsr unused_cut_left_right
    nop
    mov.b @(154, gbr), r0
    tst r0, r0
    bt .L_06039C48
    bsr unused_cut_polygon_commands
    nop
    mov.l @r15+, r13
    mov.l @r15+, r12
    mov.l @r15+, r11
    mov.l @r15+, r10
    mov.l @r15+, r8
    lds.l @r15+, pr
    rts
    nop
.L_06039C48:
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
