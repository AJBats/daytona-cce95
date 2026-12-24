/* guard_band_clip: CCE's 06034F06-06034F5B
 * Cuts a polygon that reaches far outside the view on each side in turn. Not a function: a piece of
 * triangle_to_screen. */
    .global guard_band_clip
guard_band_clip:
    sts.l pr, @-r15
    mov.l r8, @-r15
    mov.l r10, @-r15
    mov.l r11, @-r15
    mov.l r12, @-r15
    mov.l r13, @-r15
    bsr polygon_turn_corners
    nop
    mov r9, r0
    mov.l r0, @(164, gbr)
    bsr cut_list_begin
    mov #0x4, r0
    mov.l @(16, r14), r8
    mov.l @(20, r14), r9
    bsr cut_top_bottom
    nop
    mov.b @(153, gbr), r0
    tst r0, r0
    bt .L_06034F4A
    bsr cut_left_right
    nop
    mov.b @(154, gbr), r0
    tst r0, r0
    bt .L_06034F4A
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
.L_06034F4A:
    mov.l @r15+, r13
    mov.l @r15+, r12
    mov.l @r15+, r11
    mov.l @r15+, r10
    mov.l @r15+, r8
    add #0x4, r15
    lds.l @r15+, pr
    rts
    nop
