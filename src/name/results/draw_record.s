/* draw_record: CCE's 06029044-06029111
 * Draws one record (12 bytes on the stack: initials, car, gearbox, mark, time) at column r5, row
 * r6. */
    .global draw_record
draw_record:
    mov.l r14, @-r15
    mov r6, r3
    mov.l r13, @-r15
    mov.l r12, @-r15
    mov.l r11, @-r15
    mov r5, r12
    mov.l .L_pool_06029244, r14
    mov r4, r11
    mov.l .L_draw_text_06029248, r3
    mov r14, r7
    mov.l r10, @-r15
    mov r11, r5
    mov.l r9, @-r15
    mov.l r8, @-r15
    sts.l pr, @-r15
    add #-0x4, r15
    mov.l r6, @r15
    mov r15, r13
    mov.l r6, @-r15
    add #0x24, r13
    mov r12, r6
    jsr @r3
    mov r13, r4
    mov r14, r7
    mov.l .L_draw_time_0602924C, r3
    mov r12, r6
    mov.l @(4, r15), r2
    mov r11, r5
    mov.l r2, @-r15
    add #0x7, r5
    jsr @r3
    mov.l @(8, r13), r4
    mov.l .L_draw_car_icon_06029250, r3
    add #0x8, r15
    mov.b @(4, r13), r0
    extu.b r12, r7
    extu.b r11, r6
    add #0x1A, r6
    mov r14, r5
    jsr @r3
    mov r0, r4
    mov #0x3, r10
    mov.b @(5, r13), r0
    extu.b r12, r8
    tst r0, r0
    bf/s .L_060290BC
    extu.b r11, r9
    mov #0x70, r3
    mov.l .L_pool_06029254, r2
    mov #0x4, r1
    mov.l .L_pool_06029258, r4
    mov r8, r7
    mov.l r3, @-r15
    mov r9, r6
    mov.l r2, @-r15
    add #0x22, r6
    mov.l r10, @-r15
    mov.l r1, @-r15
    bra .L_060290D4
    mov r14, r5
.L_060290BC:
    mov.l .L_pool_06029254, r2
    mov #0x4, r1
    mov.l .L_pool_0602925C, r4
    mov #0x70, r3
    mov.l r3, @-r15
    mov r8, r7
    mov.l r2, @-r15
    mov r9, r6
    mov.l r10, @-r15
    mov r14, r5
    mov.l r1, @-r15
    add #0x22, r6
.L_060290D4:
    mov.l .L_draw_picture_06029260, r3
    jsr @r3
    nop
    mov.b @(6, r13), r0
    tst r0, r0
    bt/s .L_060290FE
    add #0x10, r15
    mov #0x70, r3
    mov.l .L_pool_06029254, r2
    mov r8, r7
    mov.l .L_pool_06029264, r4
    mov r9, r6
    mov.l .L_draw_picture_06029260, r1
    add #0x29, r6
    mov.l r3, @-r15
    mov.l r2, @-r15
    mov.l r10, @-r15
    mov.l r10, @-r15
    jsr @r1
    mov r14, r5
    add #0x10, r15
.L_060290FE:
    add #0x4, r15
    lds.l @r15+, pr
    mov.l @r15+, r8
    mov.l @r15+, r9
    mov.l @r15+, r10
    mov.l @r15+, r11
    mov.l @r15+, r12
    mov.l @r15+, r13
    rts
    mov.l @r15+, r14
