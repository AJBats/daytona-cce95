/* draw_time_attack_records: CCE's 06034776-0603484D
 * Draws time attack's five best totals and, if a lap is stored, the line about it. */
    .global draw_time_attack_records
draw_time_attack_records:
    mov.l r14, @-r15
    mov.l r13, @-r15
    mov.l r12, @-r15
    mov.l r11, @-r15
    mov.l r10, @-r15
    mov.l r9, @-r15
    mov.l r8, @-r15
    sts.l pr, @-r15
    sts.l macl, @-r15
    add #-0x4, r15
    bsr clear_records_list
    nop
    mov.l .L_pool_06034880, r12
    mov.l .L_records_course_0603488C, r4
    bsr has_stored_lap
    mov.b @r4, r4
    tst r0, r0
    bt .L_060347B8
    mov #0x4, r1
    mov.l .L_pool_06034894, r4
    mov #0x29, r7
    mov.w .L_wpool_06034870, r3
    mov #0x3E, r6
    mov.l .L_pool_06034890, r2
    mov.l r3, @-r15
    mov.l r2, @-r15
    mov #0x13, r3
    mov.l r1, @-r15
    mov.l r3, @-r15
    mov.l .L_draw_picture_06034898, r2
    jsr @r2
    mov r12, r5
    add #0x10, r15
.L_060347B8:
    mov.w .L_wpool_06034870, r3
    mov #0x2, r1
    mov.l .L_pool_0603489C, r4
    mov #0x2F, r7
    mov.l .L_pool_06034890, r2
    mov #0x3E, r6
    mov.l r3, @-r15
    mov #0x15, r3
    mov.l r2, @-r15
    mov.l r1, @-r15
    mov.l r3, @-r15
    mov.l .L_draw_picture_06034898, r2
    jsr @r2
    mov r12, r5
    mov.l .L_records_course_0603488C, r3
    mov #0x50, r8
    add #0x10, r15
    mov #0x0, r4
    mov.l r3, @r15
    mov #0x5, r9
    mov r4, r14
    mov #0x18, r10
    mov r4, r11
    mov #0x1, r13
.L_060347E8:
    mov.l r8, @-r15
    mov r12, r7
    mov.l .L_draw_two_digits_spaced_060348A0, r2
    mov r14, r6
    mov r14, r3
    shll r6
    add r3, r6
    add #0x18, r6
    mov #0x29, r5
    jsr @r2
    mov r13, r4
    exts.b r11, r1
    mov.l .L_pool_060348A4, r0
    mov r10, r5
    mov.l @(4, r15), r3
    mov.b @r3, r2
    extu.b r2, r2
    mov #0x3C, r3
    muls.w r3, r2
    sts macl, r2
    exts.w r2, r2
    add r0, r2
    add r2, r1
    mov #0xC, r2
    sub r2, r15
    mov.l @r1, r2
    mov.l r2, @r15
    mov.l @(4, r1), r2
    mov.l r2, @(4, r15)
    mov.l @(8, r1), r2
    mov.l r2, @(8, r15)
    bsr draw_record
    mov #0x2F, r4
    add #0x10, r15
    add #0x1, r14
    add #0x3, r10
    add #0xC, r11
    cmp/ge r9, r14
    bf/s .L_060347E8
    add #0x1, r13
    add #0x4, r15
    lds.l @r15+, macl
    lds.l @r15+, pr
    mov.l @r15+, r8
    mov.l @r15+, r9
    mov.l @r15+, r10
    mov.l @r15+, r11
    mov.l @r15+, r12
    mov.l @r15+, r13
    rts
    mov.l @r15+, r14
