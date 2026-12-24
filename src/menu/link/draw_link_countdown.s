/* draw_link_countdown: CCE's 0602DC48-0602DC79
 * Draws the waiting screen's countdown, r4. */
    .global draw_link_countdown
draw_link_countdown:
    sts.l pr, @-r15
    add #-0x4, r15
    mov.b r4, @r15
    mov.b @r15, r0
    extu.b r0, r0
    cmp/eq #0x9, r0
    bf .L_0602DC6C
    mov #0x10, r2
    mov.l .L_pool_0602DD44, r3
    mov #0x1D, r7
    mov.l .L_clear_box_0602DD48, r1
    mov #0x3D, r6
    mov.l r2, @-r15
    mov #0x17, r5
    mov.l r3, @-r15
    jsr @r1
    mov #0x39, r4
    add #0x8, r15
.L_0602DC6C:
    mov.b @r15, r4
    mov #0x17, r6
    mov.l .L_draw_link_number_0602DD4C, r3
    mov #0x39, r5
    add #0x4, r15
    jmp @r3
    lds.l @r15+, pr
