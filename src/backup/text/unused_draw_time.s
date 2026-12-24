/* unused_draw_time: CCE's 0602C6F0-0602C779
 * Draws a time of ticks as minutes ' seconds " hundredths with draw_text. */
    .global unused_draw_time
unused_draw_time:
    mov.l r14, @-r15
    mov.l r13, @-r15
    mov.l r12, @-r15
    mov r7, r13
    mov.w .L_wpool_0602C85C, r0
    mov r6, r12
    mov.l .L_pool_0602C860, r3
    mov r13, r7
    mov.l r11, @-r15
    mov r12, r6
    mov.l r10, @-r15
    mov r5, r11
    sts.l pr, @-r15
    mov r4, r10
    mov.l @(24, r15), r14
    mov r11, r5
    mov.l r14, @-r15
    jsr @r3
    mov r10, r1
    bsr unused_draw_two_digits_spaced
    mov r0, r4
    mov r13, r7
    mov.l r14, @-r15
    mov r12, r6
    mov r11, r5
    add #0x4, r5
    bsr FUN_0602C1E2
    mov #0x27, r4
    mov.l r14, @-r15
    mov r13, r7
    mov.l .L_pool_0602C860, r2
    mov r12, r6
    mov r11, r5
    add #0x6, r5
    mov r10, r1
    jsr @r2
    mov #0x64, r0
    mov r0, r1
    mov.l .L_pool_0602C864, r3
    jsr @r3
    mov #0x3C, r0
    bsr unused_draw_two_digits
    mov r0, r4
    mov r13, r7
    mov.l r14, @-r15
    mov r12, r6
    mov r11, r5
    add #0xA, r5
    bsr FUN_0602C1E2
    mov #0x22, r4
    mov.l r14, @-r15
    mov r13, r7
    mov.l .L_pool_0602C864, r2
    mov r12, r6
    mov r11, r5
    add #0xC, r5
    mov r10, r1
    jsr @r2
    mov #0x64, r0
    bsr unused_draw_two_digits
    mov r0, r4
    add #0x14, r15
    lds.l @r15+, pr
    mov.l @r15+, r10
    mov.l @r15+, r11
    mov.l @r15+, r12
    mov.l @r15+, r13
    rts
    mov.l @r15+, r14
