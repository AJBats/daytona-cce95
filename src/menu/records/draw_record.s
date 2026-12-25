/* draw_record: CCE's 06033E30-06033F1B
 * Draws one record (12 bytes on the stack: initials, car, gearbox, mark, time) at column r4, row
 * r5. */
    .global draw_record
draw_record:
    mov.l r14, @-r15
    mov #0x50, r3
    mov.l .L_draw_text_06033EFC, r2
    mov.l r13, @-r15
    mov.l r12, @-r15
    mov.l r11, @-r15
    mov.l r10, @-r15
    mov r5, r11
    mov.l .L_pool_06033EF8, r14
    mov r11, r6
    mov.l r9, @-r15
    mov r14, r7
    mov.l r8, @-r15
    mov r4, r9
    sts.l pr, @-r15
    mov r9, r5
    mov r15, r13
    add #0x20, r13
    mov.l r3, @-r15
    jsr @r2
    mov r13, r4
    mov #0x50, r3
    mov.l .L_draw_time_06033F00, r2
    mov r14, r7
    mov.l r3, @-r15
    mov r11, r6
    mov r9, r5
    add #0x7, r5
    jsr @r2
    mov.l @(8, r13), r4
    mov.l .L_draw_car_icon_06033F04, r3
    add #0x8, r15
    mov.b @(4, r13), r0
    extu.b r11, r7
    extu.b r9, r6
    add #0x18, r6
    mov r14, r5
    jsr @r3
    mov r0, r4
    mov #0x3, r12
    mov.b @(5, r13), r0
    extu.b r11, r8
    tst r0, r0
    bf/s .L_06033EA2
    extu.b r9, r10
    mov r8, r7
    mov.l .L_pool_06033F0C, r4
    mov r10, r6
    mov.w .L_wpool_06033EF6, r3
    add #0x1E, r6
    mov.l .L_pool_06033F08, r2
    mov.l r3, @-r15
    mov.l r2, @-r15
    mov.l r12, @-r15
    mov.l r12, @-r15
    bra .L_06033EB8
    mov r14, r5
.L_06033EA2:
    mov r8, r7
    mov.l .L_pool_06033F10, r4
    mov r10, r6
    mov.w .L_wpool_06033EF6, r2
    mov r14, r5
    mov.l .L_pool_06033F08, r3
    add #0x1E, r6
    mov.l r2, @-r15
    mov.l r3, @-r15
    mov.l r12, @-r15
    mov.l r12, @-r15
.L_06033EB8:
    mov.l .L_draw_picture_06033F14, r1
    jsr @r1
    nop
    mov.b @(6, r13), r0
    tst r0, r0
    bt/s .L_06033EE4
    add #0x10, r15
    mov #0x2, r1
    mov.l .L_pool_06033F18, r4
    mov r8, r7
    mov.w .L_wpool_06033EF6, r3
    mov r10, r6
    mov.l .L_pool_06033F08, r2
    add #0x22, r6
    mov.l r3, @-r15
    mov.l r2, @-r15
    mov.l r12, @-r15
    mov.l r1, @-r15
    mov.l .L_draw_picture_06033F14, r3
    jsr @r3
    mov r14, r5
    add #0x10, r15
.L_06033EE4:
    lds.l @r15+, pr
    mov.l @r15+, r8
    mov.l @r15+, r9
    mov.l @r15+, r10
    mov.l @r15+, r11
    mov.l @r15+, r12
    mov.l @r15+, r13
    rts
    mov.l @r15+, r14
.L_wpool_06033EF6:
    .2byte 0x0090
    .balign 4
.L_pool_06033EF8:
    .4byte MAP_NBG3
.L_draw_text_06033EFC:
    .4byte draw_text
.L_draw_time_06033F00:
    .4byte draw_time
.L_draw_car_icon_06033F04:
    .4byte draw_car_icon
.L_pool_06033F08:
    .4byte CHARS_TEXT
.L_pool_06033F0C:
    .4byte REC_AT_MAP
.L_pool_06033F10:
    .4byte REC_MT_MAP
.L_draw_picture_06033F14:
    .4byte draw_picture
.L_pool_06033F18:
    .4byte REC_MIRROR_MARK_MAP
