/* unused_cut_top_bottom: CCE's 0602F374-0602F3D7
 * Cuts the polygon in the cutter's list at the lines r9 above and below the middle. */
    .global unused_cut_top_bottom
unused_cut_top_bottom:
    sts.l pr, @-r15
    mov.w .L_wpool_0602F4DE, r10
    add r14, r10
    mov.w .L_wpool_0602F4E0, r11
    add r14, r11
    mov #0x0, r0
    mov.b r0, @(153, gbr)
.L_0602F382:
    mov.b @(4, r10), r0
    mov #0x3, r1
    and r0, r1
    mov.b @(12, r10), r0
    shll2 r1
    and #0x3, r0
    or r0, r1
    shll r1
    mova DAT_0602F3B8, r0
    mov.w @(r0, r1), r0
    bsrf r0
    nop
.L_base_0602F39A:
    add #0x8, r10
    mov.b @(152, gbr), r0
    dt r0
    bf/s .L_0602F382
    mov.b r0, @(152, gbr)
    mov.w .L_wpool_0602F4E0, r10
    add r14, r10
    mov.l @(0, r10), r0
    mov.l r0, @(0, r11)
    mov.b @(4, r10), r0
    mov.b r0, @(4, r11)
    lds.l @r15+, pr
    rts
    nop
    nop
    .balign 4
DAT_0602F3B8:
    .2byte unused_cut_y_inside - .L_base_0602F39A
    .2byte unused_cut_y_out_top - .L_base_0602F39A
    .2byte unused_cut_y_out_bottom - .L_base_0602F39A
    .2byte FUN_0602F474 - .L_base_0602F39A
    .2byte unused_cut_y_in_top - .L_base_0602F39A
    .2byte FUN_0602F474 - .L_base_0602F39A
    .2byte unused_cut_y_top_to_bottom - .L_base_0602F39A
    .2byte FUN_0602F474 - .L_base_0602F39A
    .2byte unused_cut_y_in_bottom - .L_base_0602F39A
    .2byte unused_cut_y_bottom_to_top - .L_base_0602F39A
    .2byte FUN_0602F474 - .L_base_0602F39A
    .2byte FUN_0602F474 - .L_base_0602F39A
    .2byte FUN_0602F474 - .L_base_0602F39A
    .2byte FUN_0602F474 - .L_base_0602F39A
    .2byte FUN_0602F474 - .L_base_0602F39A
    .2byte FUN_0602F474 - .L_base_0602F39A
