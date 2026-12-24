/* draw_lap_time: CCE's 06029A80-06029B4D
 * Draws a time as minutes ' seconds " hundredths with draw_lap_text; the records screen's lap
 * times. */
    .global draw_lap_time
draw_lap_time:
    mov.l r14, @-r15
    mov.l r13, @-r15
    mov.l r12, @-r15
    mov r7, r13
    mov.w .L_wpool_06029B80, r0
    mov r13, r7
    mov.l .L_pool_06029B84, r3
    mov.l r11, @-r15
    mov.l r10, @-r15
    mov r5, r11
    mov.l r9, @-r15
    mov r6, r10
    sts.l pr, @-r15
    mov r4, r9
    add #-0x10, r15
    mov r10, r6
    mov.l @(44, r15), r12
    mov r11, r5
    mov.l r12, @-r15
    jsr @r3
    mov r9, r1
    bsr draw_lap_one
    mov r0, r4
    mov #0x2, r14
    mov.l .L_pool_06029B88, r3
    mov #0x3, r1
    mov.l .L_pool_06029B90, r4
    mov #0x21, r6
    mov.l .L_pool_06029B8C, r2
    mov r14, r7
    or r12, r3
    mov.l r3, @(4, r15)
    mov.l r3, @-r15
    extu.b r10, r3
    mov.l r2, @-r15
    extu.b r11, r2
    mov.l r1, @-r15
    mov.l r14, @-r15
    mov.l r3, @(32, r15)
    mov.l r3, @-r15
    mov.l r2, @(32, r15)
    add r14, r2
    mov.l r2, @-r15
    mov.l r13, @-r15
    mov.l r4, @(36, r15)
    bsr put_box
    mov #0x0, r5
    mov r13, r7
    mov.l .L_pool_06029B84, r2
    mov r10, r6
    mov.l r12, @-r15
    mov r11, r5
    add #0x4, r5
    mov r9, r1
    jsr @r2
    mov #0x64, r0
    mov.l .L_pool_06029B94, r3
    mov r0, r1
    jsr @r3
    mov #0x3C, r0
    bsr draw_lap_two
    mov r0, r4
    mov.l @(36, r15), r3
    mov #0x40, r0
    mov.l .L_pool_06029B8C, r2
    mov r14, r7
    mov.l r3, @-r15
    mov #0x1E, r6
    mov.l r2, @-r15
    mov #0x3, r3
    mov.l r3, @-r15
    mov.l r14, @-r15
    mov.l @(r0, r15), r1
    mov #0x40, r0
    mov.l r1, @-r15
    mov.l @(r0, r15), r1
    add #0x8, r1
    mov #0x44, r0
    mov.l r1, @-r15
    mov.l r13, @-r15
    mov.l @(r0, r15), r4
    bsr put_box
    mov #0x0, r5
    mov r13, r7
    mov.l .L_pool_06029B94, r3
    mov r10, r6
    mov.l r12, @-r15
    mov r11, r5
    add #0xA, r5
    mov r9, r1
    jsr @r3
    mov #0x64, r0
    bsr draw_lap_two
    mov r0, r4
    add #0x54, r15
    lds.l @r15+, pr
    mov.l @r15+, r9
    mov.l @r15+, r10
    mov.l @r15+, r11
    mov.l @r15+, r12
    mov.l @r15+, r13
    rts
    mov.l @r15+, r14
