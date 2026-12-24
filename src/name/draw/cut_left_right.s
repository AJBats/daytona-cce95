/* cut_left_right: CCE's 0603527C-060352D3
 * Cuts the polygon cut_top_bottom left at the lines r8 left and right of the middle. */
    .global cut_left_right
cut_left_right:
    sts.l pr, @-r15
    mov.w .L_wpool_060353BE, r10
    add r14, r10
    mov.w .L_wpool_060353C0, r11
    add r14, r11
    mov #0x0, r0
    mov.b r0, @(154, gbr)
.L_0603528A:
    mov.b @(4, r10), r0
    mov #0xC, r1
    and r0, r1
    mov.b @(12, r10), r0
    and #0xC, r0
    shlr2 r0
    or r0, r1
    shll r1
    mova DAT_060352B4, r0
    mov.w @(r0, r1), r0
    bsrf r0
    nop
.L_base_060352A2:
    add #0x8, r10
    mov.b @(153, gbr), r0
    dt r0
    bf/s .L_0603528A
    mov.b r0, @(153, gbr)
    lds.l @r15+, pr
    rts
    nop
    nop
    .balign 4
DAT_060352B4:
    .2byte cut_x_inside - .L_base_060352A2
    .2byte cut_x_out_left - .L_base_060352A2
    .2byte cut_x_out_right - .L_base_060352A2
    .2byte cut_x_outside - .L_base_060352A2
    .2byte cut_x_in_left - .L_base_060352A2
    .2byte cut_x_outside - .L_base_060352A2
    .2byte cut_x_left_to_right - .L_base_060352A2
    .2byte cut_x_outside - .L_base_060352A2
    .2byte cut_x_in_right - .L_base_060352A2
    .2byte cut_x_right_to_left - .L_base_060352A2
    .2byte cut_x_outside - .L_base_060352A2
    .2byte cut_x_outside - .L_base_060352A2
    .2byte cut_x_outside - .L_base_060352A2
    .2byte cut_x_outside - .L_base_060352A2
    .2byte cut_x_outside - .L_base_060352A2
    .2byte cut_x_outside - .L_base_060352A2
