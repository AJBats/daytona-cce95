/* draw_course_select: CCE's 0602EA08-0602EA4D
 * Draws the course select: heading, names, picture and, in time attack, the times. */
    .global draw_course_select
draw_course_select:
    sts.l pr, @-r15
    mov #0x4, r1
    mov.l .L_pool_0602EB34, r5
    mov #0x15, r7
    mov.w .L_wpool_0602EB2A, r3
    add #-0x4, r15
    mov.l .L_pool_0602EB30, r2
    mov.b r4, @r15
    mov.l r3, @-r15
    mov #0x25, r3
    mov.l .L_pool_0602EB38, r4
    mov.l r2, @-r15
    mov.l r1, @-r15
    mov.l r3, @-r15
    mov.l .L_draw_picture_0602EB3C, r2
    jsr @r2
    mov #0x31, r6
    add #0x10, r15
    mov.b @r15, r4
    bsr draw_course_names
    nop
    mov.l .L_pool_0602EB40, r2
    bsr load_course_picture
    mov.b @r2, r4
    mov.l .L_menu_state_0602EB44, r3
    mov.b @r3, r0
    cmp/eq #0xB, r0
    bf .L_0602EA46
    add #0x4, r15
    bra draw_course_times
    lds.l @r15+, pr
.L_0602EA46:
    add #0x4, r15
    lds.l @r15+, pr
    rts
    nop
