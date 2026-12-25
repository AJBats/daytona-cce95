/* unused_draw_select_time: CCE's 0602C7DA-0602C849
 * Draws a time with draw_time_attack_digits: minutes, seconds, hundredths. The marks between them
 * are not drawn here. */
    .global unused_draw_select_time
unused_draw_select_time:
    mov.l r14, @-r15
    mov.l r13, @-r15
    mov r7, r13
    mov.w .L_wpool_0602C85C, r0
    mov r13, r7
    mov.l .L_pool_0602C860, r3
    mov.l r12, @-r15
    mov.l r11, @-r15
    mov r6, r12
    mov.l r10, @-r15
    mov r5, r11
    sts.l pr, @-r15
    mov r4, r10
    mov.l @(24, r15), r14
    mov r12, r6
    mov.l r14, @-r15
    mov r11, r5
    add #0x2, r5
    jsr @r3
    mov r10, r1
    bsr unused_draw_time_attack_one
    mov r0, r4
    mov r13, r7
    mov.l .L_pool_0602C860, r3
    mov r12, r6
    mov.l r14, @-r15
    mov r11, r5
    add #0x6, r5
    mov r10, r1
    jsr @r3
    mov #0x64, r0
    mov.l .L_pool_0602C864, r2
    mov r0, r1
    jsr @r2
    mov #0x3C, r0
    bsr unused_draw_time_attack_two
    mov r0, r4
    mov.l r14, @-r15
    mov r13, r7
    mov.l .L_pool_0602C864, r2
    mov r12, r6
    mov r11, r5
    add #0xC, r5
    mov r10, r1
    jsr @r2
    mov #0x64, r0
    bsr unused_draw_time_attack_two
    mov r0, r4
    add #0xC, r15
    lds.l @r15+, pr
    mov.l @r15+, r10
    mov.l @r15+, r11
    mov.l @r15+, r12
    mov.l @r15+, r13
    rts
    mov.l @r15+, r14
