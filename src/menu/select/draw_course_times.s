/* draw_course_times: CCE's 0602E658-0602E6FF
 * Draws the course's best lap (the sum of its section times) and the first record of the arcade
 * race (menu_state A) or the time attack (B). */
    .global draw_course_times
draw_course_times:
    mov.l r14, @-r15
    mov #0x10, r7
    mov.w .L_wpool_0602E73C, r1
    mov.l r13, @-r15
    mov.l r12, @-r15
    mov #0x0, r13
    mov.l .L_menu_state_0602E74C, r14
    mov r13, r4
    mov.l .L_pool_0602E748, r12
    mov r13, r5
    mov.l r10, @-r15
    sts.l pr, @-r15
    sts.l macl, @-r15
    add #-0x4, r15
    mov.l .L_pool_0602E744, r10
.L_0602E676:
    mov r5, r0
    mov.b @r14, r6
    add #0x4, r5
    mov.b @r12, r2
    add r1, r6
    mov r6, r3
    shll2 r6
    add r3, r6
    add r2, r6
    mov r6, r3
    shll r6
    add r3, r6
    shll2 r6
    shll r6
    extu.b r6, r6
    add r10, r6
    mov.l r6, @r15
    add #0x8, r6
    mov.l @(r0, r6), r3
    add r3, r4
    add r5, r6
    mov.l @r6, r2
    add #0x4, r5
    cmp/hs r7, r5
    bf/s .L_0602E676
    add r2, r4
    mov #0xF, r6
    mov.l .L_draw_select_time_0602E754, r2
    mov.l r13, @-r15
    mov.l .L_pool_0602E750, r7
    jsr @r2
    mov #0x17, r5
    add #0x4, r15
    mov.b @r14, r0
    cmp/eq #0xA, r0
    bf/s .L_0602E6D0
    mov r13, r4
    mov.b @r12, r4
    mov.w .L_wpool_0602E73E, r3
    mov.l .L_pool_0602E758, r0
    muls.w r3, r4
    sts macl, r4
    exts.w r4, r4
    bra .L_0602E6E4
    mov.l @(r0, r4), r4
.L_0602E6D0:
    mov.b @r14, r0
    cmp/eq #0xB, r0
    bf .L_0602E6E4
    mov #0x3C, r3
    mov.l .L_pool_0602E75C, r0
    mov.b @r12, r4
    muls.w r3, r4
    sts macl, r4
    exts.w r4, r4
    mov.l @(r0, r4), r4
.L_0602E6E4:
    mov.l r13, @-r15
    mov #0x17, r6
    mov.l .L_draw_select_time_0602E754, r3
    mov.l .L_pool_0602E750, r7
    jsr @r3
    mov r6, r5
    add #0x8, r15
    lds.l @r15+, macl
    lds.l @r15+, pr
    mov.l @r15+, r10
    mov.l @r15+, r12
    mov.l @r15+, r13
    rts
    mov.l @r15+, r14
