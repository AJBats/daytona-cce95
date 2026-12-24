/* draw_best_sections: CCE's 06029F0C-06029F67
 * Draws the section times of the course's best lap. */
    .global draw_best_sections
draw_best_sections:
    mov.l r14, @-r15
    mov #0x0, r14
    mov.l r13, @-r15
    mov.l r12, @-r15
    mov.l r11, @-r15
    mov.l r10, @-r15
    mov.l r9, @-r15
    mov.l r8, @-r15
    sts.l pr, @-r15
    mov.l .L_pool_0602A008, r8
    mov.l .L_course_sections_0602A004, r9
    mov.l .L_pool_0602A000, r10
    mov.l .L_draw_time_06029FE8, r11
    mov.l .L_pool_06029FDC, r13
    bra .L_06029F4E
    mov #0x10, r12
.L_06029F2C:
    mov.l r12, @-r15
    mov r13, r7
    mov r14, r6
    mov r14, r3
    shll r6
    add r3, r6
    add #0x1C, r6
    mov #0x34, r5
    mov r14, r4
    shll2 r4
    mov r8, r3
    add #0x8, r3
    add r3, r4
    jsr @r11
    mov.l @r4, r4
    add #0x4, r15
    add #0x1, r14
.L_06029F4E:
    mov.b @r10, r0
    mov.b @(r0, r9), r3
    cmp/ge r3, r14
    bf .L_06029F2C
    lds.l @r15+, pr
    mov.l @r15+, r8
    mov.l @r15+, r9
    mov.l @r15+, r10
    mov.l @r15+, r11
    mov.l @r15+, r12
    mov.l @r15+, r13
    rts
    mov.l @r15+, r14
