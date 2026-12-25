/* draw_rival_course_cursor: CCE's 0602EBAA-0602EBDF
 * Draws the pointing hand, XBAND_HAND_MAP, at column r4, row r5: the other player's cursor on the
 * course names when playing by modem. */
    .global draw_rival_course_cursor
draw_rival_course_cursor:
    mov r5, r0
    mov.l .L_pool_0602ECE0, r2
    mov #0x4, r1
    sts.l pr, @-r15
    mov #0x70, r3
    mov.l .L_pool_0602ECD8, r5
    add #-0x8, r15
    mov.b r4, @r15
    mov.b r0, @(4, r15)
    mov.l r3, @-r15
    mov #0x14, r0
    mov.l .L_pool_0602ECE4, r4
    mov #0x6, r3
    mov.l r2, @-r15
    mov.l r1, @-r15
    mov.l r3, @-r15
    mov.b @(r0, r15), r7
    mov.l .L_draw_picture_0602ECE8, r2
    extu.b r7, r7
    mov #0x10, r0
    mov.b @(r0, r15), r6
    jsr @r2
    extu.b r6, r6
    add #0x18, r15
    lds.l @r15+, pr
    rts
    nop
