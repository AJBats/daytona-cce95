/* draw_course_picture: CCE's 0602E8F4-0602E9A9
 * Draws the picture of course r4, centred by its size. */
    .global draw_course_picture
draw_course_picture:
    mov.l r14, @-r15
    mov #0x1, r7
    mov.l r13, @-r15
    mov #0x23, r6
    mov.l .L_course_picture_y_0602E9F0, r14
    exts.b r4, r0
    mov.l r12, @-r15
    cmp/eq #0x0, r0
    mov.l .L_course_picture_columns_0602E9EC, r13
    mov.l r11, @-r15
    sts.l pr, @-r15
    mov.l .L_course_picture_rows_0602E9E4, r11
    mov.l .L_course_picture_x_0602E9E8, r12
    bt/s .L_0602E926
    mov #0x4, r5
    cmp/eq #0x1, r0
    bt .L_0602E942
    cmp/eq #0x2, r0
    bt .L_0602E95E
    cmp/eq #0x3, r0
    bt .L_0602E934
    cmp/eq #0x4, r0
    bt .L_0602E94E
    bra .L_0602E96C
    nop
.L_0602E926:
    mov #0x15, r3
    mov.w r6, @r12
    mov #0x5, r2
    mov.w r3, @r14
    mov.w r5, @r13
    bra .L_0602E96C
    mov.w r2, @r11
.L_0602E934:
    mov.w r6, @r12
    mov #0x13, r2
    mov.w r2, @r14
    mov #0x6, r3
    mov.w r5, @r13
    bra .L_0602E96C
    mov.w r3, @r11
.L_0602E942:
    mov #0x24, r1
    mov.w r1, @r12
    mov #0x1B, r3
    mov.w r3, @r14
    bra .L_0602E96A
    mov.w r5, @r13
.L_0602E94E:
    mov #0x22, r3
    mov.w r3, @r12
    mov #0x18, r2
    mov.w r2, @r14
    mov #0x5, r3
    mov.w r3, @r13
    bra .L_0602E96C
    mov.w r5, @r11
.L_0602E95E:
    mov #0x1E, r3
    mov.w r3, @r12
    mov #0x1C, r2
    mov.w r2, @r14
    mov #0x6, r3
    mov.w r3, @r13
.L_0602E96A:
    mov.w r7, @r11
.L_0602E96C:
    mov.w .L_wpool_0602E9B6, r3
    mov #0x38, r7
    mov.l .L_pool_0602E9F4, r5
    mov.l r3, @-r15
    mov.l .L_pool_0602E9D4, r2
    mov.l r2, @-r15
    mov.w @r14, r1
    extu.w r1, r1
    mov.l r1, @-r15
    mov.w @r12, r0
    mov.l .L_put_box_256_0602E9FC, r3
    extu.w r0, r0
    mov.l r0, @-r15
    mov.w @r14, r1
    mov.w @r13, r6
    extu.w r1, r1
    mov.l .L_course_picture_map_0602E9F8, r0
    extu.w r6, r6
    sub r1, r7
    mov.w @r11, r1
    extu.w r1, r1
    sub r1, r7
    jsr @r3
    mov.l @r0, r4
    add #0x10, r15
    lds.l @r15+, pr
    mov.l @r15+, r11
    mov.l @r15+, r12
    mov.l @r15+, r13
    rts
    mov.l @r15+, r14
