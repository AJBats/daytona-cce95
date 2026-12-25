/* unused_guard_band_clip: CCE's 0602F16E-0602F1C3
 * Cuts a polygon that reaches far outside the view on each side in turn. Not a function: a piece of
 * unused_triangle_to_screen. */
    .global unused_guard_band_clip
unused_guard_band_clip:
    sts.l pr, @-r15
    mov.l r8, @-r15
    mov.l r10, @-r15
    mov.l r11, @-r15
    mov.l r12, @-r15
    mov.l r13, @-r15
    bsr unused_polygon_turn_corners
    nop
    mov r9, r0
    mov.l r0, @(164, gbr)
    bsr unused_cut_list_begin
    mov #0x4, r0
    mov.l @(16, r14), r8
    mov.l @(20, r14), r9
    bsr unused_cut_top_bottom
    nop
    mov.b @(153, gbr), r0
    tst r0, r0
    bt .L_0602F1B2
    bsr unused_cut_left_right
    nop
    mov.b @(154, gbr), r0
    tst r0, r0
    bt .L_0602F1B2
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
.L_0602F1B2:
    mov.l @r15+, r13
    mov.l @r15+, r12
    mov.l @r15+, r11
    mov.l @r15+, r10
    mov.l @r15+, r8
    add #0x4, r15
    lds.l @r15+, pr
    rts
    nop
