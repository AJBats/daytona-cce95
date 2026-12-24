/* draw_race_sections: CCE's 06029E94-06029F0B
 * Draws the section times of this race's best lap, or dashes. */
    .global draw_race_sections
draw_race_sections:
    mov.l r14, @-r15
    mov #0x0, r14
    mov.l r13, @-r15
    mov.l r12, @-r15
    mov.l r11, @-r15
    mov.l r10, @-r15
    mov.l r9, @-r15
    mov.l r8, @-r15
    sts.l pr, @-r15
    mov.l .L_pool_06029FE0, r11
    mov.l .L_no_time_text_06029FEC, r8
    mov.l .L_draw_text_06029FF0, r9
    mov.l .L_pool_06029FE4, r10
    mov.l .L_pool_06029FDC, r12
    bra .L_06029EEE
    mov #0x10, r13
.L_06029EB4:
    mov.w @r11, r2
    mov r14, r6
    mov r14, r3
    shll r6
    add r3, r6
    extu.w r2, r2
    cmp/pl r2
    bf/s .L_06029EE0
    add #0x1C, r6
    mov r12, r7
    mov.l .L_draw_time_06029FE8, r2
    mov #0x12, r5
    mov.l r13, @-r15
    mov r14, r4
    shll2 r4
    mov r10, r3
    add #0x8, r3
    add r3, r4
    jsr @r2
    mov.l @r4, r4
    bra .L_06029EEA
    nop
.L_06029EE0:
    mov.l r13, @-r15
    mov r12, r7
    mov #0x12, r5
    jsr @r9
    mov r8, r4
.L_06029EEA:
    add #0x4, r15
    add #0x1, r14
.L_06029EEE:
    mov.l .L_pool_0602A000, r3
    mov.l .L_course_sections_0602A004, r0
    mov.b @r3, r2
    mov.b @(r0, r2), r2
    cmp/ge r2, r14
    bf .L_06029EB4
    lds.l @r15+, pr
    mov.l @r15+, r8
    mov.l @r15+, r9
    mov.l @r15+, r10
    mov.l @r15+, r11
    mov.l @r15+, r12
    mov.l @r15+, r13
    rts
    mov.l @r15+, r14
