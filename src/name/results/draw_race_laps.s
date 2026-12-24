/* draw_race_laps: CCE's 06029446-06029519
 * Draws the race's lap times, dashes for a lap not driven. */
    .global draw_race_laps
draw_race_laps:
    mov.l r14, @-r15
    mov.l r13, @-r15
    mov.l r12, @-r15
    mov.l r11, @-r15
    mov.l r10, @-r15
    mov.l r9, @-r15
    mov #0x4, r10
    mov.l r8, @-r15
    sts.l pr, @-r15
    mov.l .L_pool_0602954C, r9
    add #-0xC, r15
    mov.w @r9, r3
    extu.w r3, r3
    cmp/ge r10, r3
    bt .L_06029468
    bra .L_0602946A
    mov #0x9, r12
.L_06029468:
    mov #0x0, r12
.L_0602946A:
    mov #0x60, r2
    mov.l .L_pool_0602953C, r3
    mov #0x3, r1
    mov.l .L_pool_0602957C, r4
    mov #0x18, r7
    mov.l .L_pool_06029538, r13
    mov #0x14, r6
    mov.l r2, @-r15
    mov.l r3, @-r15
    mov.l r1, @-r15
    mov #0xC, r3
    mov.l .L_draw_picture_06029544, r2
    mov.l r3, @-r15
    jsr @r2
    mov r13, r5
    mov.l .L_pool_06029548, r3
    mov #0x1E, r8
    mov.l .L_pool_06029580, r2
    add #0x10, r15
    mov #0x0, r14
    mov r12, r0
    add #0xC, r0
    mov.w r0, @(4, r15)
    mov.l r3, @(8, r15)
    mov.l r2, @r15
    bra .L_060294FC
    mov #0x10, r12
.L_060294A0:
    cmp/ge r10, r14
    bt/s .L_060294AE
    mov r14, r1
    mov.w @(4, r15), r0
    mov r0, r11
    bra .L_060294B0
    nop
.L_060294AE:
    mov r8, r11
.L_060294B0:
    mov.l .L_divide_long_06029584, r2
    jsr @r2
    mov #0x4, r0
    mov r0, r3
    mov.l @(8, r15), r2
    shll r0
    add r3, r0
    mov r0, r6
    mov.w @r2, r3
    extu.w r3, r3
    add #-0x1, r3
    cmp/gt r3, r14
    bf/s .L_060294E4
    add #0x1C, r6
    mov.l .L_pool_06029550, r2
    mov.b @r2, r3
    tst r3, r3
    bf .L_060294E4
    mov.l r12, @-r15
    mov r13, r7
    mov.l .L_no_time_text_0602955C, r4
    mov.l .L_draw_text_06029560, r3
    jsr @r3
    mov r11, r5
    bra .L_060294F8
    nop
.L_060294E4:
    mov.l r12, @-r15
    mov r13, r7
    mov.l .L_draw_time_06029558, r2
    mov r11, r5
    mov.l @(4, r15), r3
    mov r14, r4
    shll2 r4
    add r3, r4
    jsr @r2
    mov.l @r4, r4
.L_060294F8:
    add #0x4, r15
    add #0x1, r14
.L_060294FC:
    mov.w @r9, r3
    extu.w r3, r3
    add #0x1, r3
    cmp/ge r3, r14
    bf .L_060294A0
    add #0xC, r15
    lds.l @r15+, pr
    mov.l @r15+, r8
    mov.l @r15+, r9
    mov.l @r15+, r10
    mov.l @r15+, r11
    mov.l @r15+, r12
    mov.l @r15+, r13
    rts
    mov.l @r15+, r14
