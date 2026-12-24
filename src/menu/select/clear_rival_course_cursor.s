/* clear_rival_course_cursor: CCE's 0602EC08-0602EC25
 * Clears the column of draw_rival_course_cursor. */
    .global clear_rival_course_cursor
clear_rival_course_cursor:
    sts.l pr, @-r15
    mov #0x70, r3
    mov.l .L_pool_0602ECD8, r2
    mov #0x32, r7
    mov.l .L_clear_box_0602ECDC, r1
    mov #0x2E, r6
    mov.l r3, @-r15
    mov #0x1E, r5
    mov.l r2, @-r15
    jsr @r1
    mov #0x27, r4
    add #0x8, r15
    lds.l @r15+, pr
    rts
    nop
