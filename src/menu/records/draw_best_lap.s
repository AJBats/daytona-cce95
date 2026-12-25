/* draw_best_lap: CCE's 06033F1C-06034027
 * Draws the course's best lap: the sum of its section times, initials, car, gearbox. */
    .global draw_best_lap
draw_best_lap:
    mov.l r14, @-r15
    mov #0x0, r6
    mov.l r13, @-r15
    mov #0x10, r7
    mov.l r12, @-r15
    mov.l r11, @-r15
    mov.l r10, @-r15
    mov r4, r11
    mov.l r9, @-r15
    mov r6, r4
    mov.l r8, @-r15
    mov r5, r8
    sts.l pr, @-r15
    mov r6, r5
    mov r15, r14
    add #0x20, r14
.L_06033F3C:
    mov r14, r6
    add #0x8, r6
    mov r5, r0
    add #0x4, r5
    mov.l @(r0, r6), r3
    add r5, r6
    mov.l @r6, r2
    add #0x4, r5
    add r3, r4
    cmp/hs r7, r5
    bf/s .L_06033F3C
    add r2, r4
    mov.l .L_pool_06034004, r13
    mov #0x60, r2
    mov.l .L_draw_time_06034008, r3
    mov r8, r6
    mov.l r2, @-r15
    mov r13, r7
    mov r11, r5
    jsr @r3
    add #0x5, r5
    mov #0x60, r2
    mov.l .L_draw_text_0603400C, r3
    mov r13, r7
    mov.l r2, @-r15
    mov r8, r6
    mov r11, r5
    jsr @r3
    mov r14, r4
    add #0x8, r15
    mov.l .L_draw_car_icon_06034010, r3
    extu.b r8, r7
    mov.b @(4, r14), r0
    extu.b r11, r6
    add #0x16, r6
    mov r13, r5
    jsr @r3
    mov r0, r4
    mov.b @(5, r14), r0
    mov #0x3, r12
    extu.b r8, r9
    tst r0, r0
    bf/s .L_06033FAC
    extu.b r11, r10
    mov.w .L_wpool_06034000, r3
    mov r9, r7
    mov.l .L_pool_06034018, r4
    mov r10, r6
    mov.l .L_pool_06034014, r2
    add #0x1C, r6
    mov.l r3, @-r15
    mov.l r2, @-r15
    mov.l r12, @-r15
    mov.l r12, @-r15
    bra .L_06033FC2
    mov r13, r5
.L_06033FAC:
    mov.w .L_wpool_06034000, r2
    mov r9, r7
    mov.l .L_pool_0603401C, r4
    mov r10, r6
    mov.l .L_pool_06034014, r3
    mov r13, r5
    mov.l r2, @-r15
    add #0x1C, r6
    mov.l r3, @-r15
    mov.l r12, @-r15
    mov.l r12, @-r15
.L_06033FC2:
    mov.l .L_draw_picture_06034020, r1
    jsr @r1
    nop
    mov.b @(6, r14), r0
    tst r0, r0
    bt/s .L_06033FEE
    add #0x10, r15
    mov.w .L_wpool_06034000, r3
    mov #0x2, r1
    mov.l .L_pool_06034024, r4
    mov r9, r7
    mov.l .L_pool_06034014, r2
    mov r10, r6
    mov.l r3, @-r15
    add #0x20, r6
    mov.l r2, @-r15
    mov.l r12, @-r15
    mov.l r1, @-r15
    mov.l .L_draw_picture_06034020, r3
    jsr @r3
    mov r13, r5
    add #0x10, r15
.L_06033FEE:
    lds.l @r15+, pr
    mov.l @r15+, r8
    mov.l @r15+, r9
    mov.l @r15+, r10
    mov.l @r15+, r11
    mov.l @r15+, r12
    mov.l @r15+, r13
    rts
    mov.l @r15+, r14
.L_wpool_06034000:
    .2byte 0x0090
    .2byte 0xFFFF
    .balign 4
.L_pool_06034004:
    .4byte MAP_NBG2
.L_draw_time_06034008:
    .4byte draw_time
.L_draw_text_0603400C:
    .4byte draw_text
.L_draw_car_icon_06034010:
    .4byte draw_car_icon
.L_pool_06034014:
    .4byte CHARS_TEXT
.L_pool_06034018:
    .4byte REC_AT_MAP
.L_pool_0603401C:
    .4byte REC_MT_MAP
.L_draw_picture_06034020:
    .4byte draw_picture
.L_pool_06034024:
    .4byte REC_MIRROR_MARK_MAP
