/* scroll_records: CCE's 06034028-06034423
 * Draws the 20 arcade records or time attack's five and scrolls them with up and down. */
    .global scroll_records
scroll_records:
    mov.l r14, @-r15
    mov.l r13, @-r15
    mov.l r12, @-r15
    mov.l r11, @-r15
    mov.l r10, @-r15
    mov #0x3, r10
    mov.l .L_records_window_bottom_060340A8, r12
    mov.l r9, @-r15
    mov.l r8, @-r15
    mov #0x40, r9
    mov.w .L_wpool_0603409E, r0
    sts.l pr, @-r15
    sts.l macl, @-r15
    add #-0x10, r15
    mov.l .L_pool_060340A0, r5
    mov.w r0, @(4, r15)
    mov.l .L_pool_060340A4, r8
    mov #0x68, r0
    mov.l .L_records_scroll_060340AC, r13
    mov.w r0, @(8, r15)
    mov.w @r5, r4
    mov #0x10, r0
    mov.l .L_select_substep_060340B0, r11
    extu.w r4, r4
    mov.l .L_records_scroll_y_060340B4, r14
    and r4, r0
    mov.w @r14, r6
    mov.l r0, @r15
    mov.b @r11, r0
    extu.b r0, r0
    cmp/eq #0x0, r0
    bt/s .L_060340B8
    and r4, r9
    cmp/eq #0x1, r0
    bf .L_06034072
    bra .L_06034300
    nop
.L_06034072:
    cmp/eq #0x2, r0
    bf .L_0603407A
    bra .L_0603435A
    nop
.L_0603407A:
    cmp/eq #0x3, r0
    bf .L_06034082
    bra .L_06034266
    nop
.L_06034082:
    cmp/eq #0x4, r0
    bf .L_0603408A
    bra .L_060343F2
    nop
.L_0603408A:
    cmp/eq #0x5, r0
    bf .L_06034092
    bra .L_060343AC
    nop
.L_06034092:
    cmp/eq #0x6, r0
    bf .L_0603409A
    bra .L_060343E2
    nop
.L_0603409A:
    bra .L_060343F2
    nop
.L_wpool_0603409E:
    .2byte 0xFF48
    .balign 4
.L_pool_060340A0:
    .4byte main_pads
.L_pool_060340A4:
    .4byte main_remove_vblank_routine
.L_records_window_bottom_060340A8:
    .4byte records_window_bottom
.L_records_scroll_060340AC:
    .4byte records_scroll
.L_select_substep_060340B0:
    .4byte select_substep
.L_records_scroll_y_060340B4:
    .4byte records_scroll_y
.L_060340B8:
    mov.w @(4, r15), r0
    mov #0x0, r5
    mov.l .L_set_window_060341D0, r2
    mov.w r0, @r14
    mov.w .L_wpool_060341C8, r3
    mov.w r3, @r12
    mov.w .L_wpool_060341CA, r6
    mov r3, r7
    jsr @r2
    mov r5, r4
    bsr draw_records_course
    nop
    mov.l .L_records_page_060341D4, r2
    mov.b @r2, r3
    tst r3, r3
    bt .L_060340DC
    bra .L_060341FC
    nop
.L_060340DC:
    mov.w .L_wpool_060341CC, r1
    mov #0x4, r2
    mov.l .L_pool_060341DC, r5
    mov #0x30, r7
    mov.l .L_pool_060341E0, r4
    mov.l r1, @-r15
    mov.l .L_pool_060341D8, r3
    mov.l r3, @-r15
    mov.l r2, @-r15
    mov #0xE, r3
    mov.l .L_draw_picture_060341E4, r2
    mov.l r3, @-r15
    jsr @r2
    mov #0x2D, r6
    mov.l .L_records_course_060341E8, r3
    mov #0x50, r8
    mov.l .L_pool_060341F0, r9
    add #0x10, r15
    mov.l .L_records_course_was_060341EC, r2
    mov #0x0, r4
    mov.l r3, @r15
    mov #0x1, r12
    mov.l r2, @(4, r15)
    mov r4, r10
    mov r4, r13
    mov r4, r14
.L_06034110:
    mov.l r8, @-r15
    mov r9, r7
    mov.l .L_draw_two_digits_spaced_060341F4, r2
    mov r10, r6
    mov r10, r3
    shll r6
    add r3, r6
    mov #0x29, r5
    jsr @r2
    mov r12, r4
    mov.l @(4, r15), r3
    mov r13, r5
    mov.l @(8, r15), r1
    mov.b @r3, r2
    mov.l .L_pool_060341F8, r0
    extu.b r2, r2
    mov r2, r3
    shll r2
    add r3, r2
    mov.b @r1, r3
    mov.w .L_wpool_060341CE, r1
    extu.b r3, r3
    add r3, r2
    extu.b r14, r3
    muls.w r1, r2
    sts macl, r2
    exts.w r2, r2
    add r0, r2
    add r2, r3
    mov #0xC, r2
    sub r2, r15
    mov.l @r3, r2
    mov.l r2, @r15
    mov.l @(4, r3), r2
    mov.l r2, @(4, r15)
    mov.l @(8, r3), r2
    mov.l r2, @(8, r15)
    bsr draw_record
    mov #0x2F, r4
    add #0x1, r10
    mov.l r8, @-r15
    mov r9, r7
    mov.l .L_draw_two_digits_spaced_060341F4, r2
    add #0x3, r13
    add #0xC, r14
    add #0x1, r12
    mov r10, r6
    mov r10, r3
    shll r6
    add r3, r6
    mov #0x29, r5
    jsr @r2
    mov r12, r4
    mov r13, r5
    mov.l @(20, r15), r3
    mov.b @r3, r2
    mov.l @(24, r15), r1
    extu.b r2, r2
    mov.l .L_pool_060341F8, r0
    mov r2, r3
    shll r2
    add r3, r2
    mov.b @r1, r3
    extu.b r3, r3
    mov.w .L_wpool_060341CE, r1
    add r3, r2
    muls.w r1, r2
    extu.b r14, r3
    sts macl, r2
    exts.w r2, r2
    add r0, r2
    add r2, r3
    mov #0xC, r2
    sub r2, r15
    mov.l @r3, r2
    mov.l r2, @r15
    mov.l @(4, r3), r2
    mov.l r2, @(4, r15)
    mov.l @(8, r3), r2
    mov.l r2, @(8, r15)
    bsr draw_record
    mov #0x2F, r4
    add #0x20, r15
    add #0x1, r10
    add #0x3, r13
    add #0xC, r14
    mov #0x14, r2
    cmp/ge r2, r10
    bf/s .L_06034110
    add #0x1, r12
    bra .L_06034200
    nop
.L_wpool_060341C8:
    .2byte 0x0098
.L_wpool_060341CA:
    .2byte 0x02BF
.L_wpool_060341CC:
    .2byte 0x00E0
.L_wpool_060341CE:
    .2byte 0x00F0
    .balign 4
.L_set_window_060341D0:
    .4byte set_window
.L_records_page_060341D4:
    .4byte records_page
.L_pool_060341D8:
    .4byte CHARS_TEXT
.L_pool_060341DC:
    .4byte MAP_NBG2
.L_pool_060341E0:
    .4byte REC_X_UP_Z_DOWN_MAP
.L_draw_picture_060341E4:
    .4byte draw_picture
.L_records_course_060341E8:
    .4byte records_course
.L_records_course_was_060341EC:
    .4byte records_course_was
.L_pool_060341F0:
    .4byte MAP_NBG3
.L_draw_two_digits_spaced_060341F4:
    .4byte draw_two_digits_spaced
.L_pool_060341F8:
    .4byte SHARED_ARCADE_RECORDS
.L_060341FC:
    bsr draw_time_attack_records
    nop
.L_06034200:
    mov.l .L_pool_060342DC, r3
    mov #0x4, r2
    mov.l .L_pool_060342E0, r5
    mov #0x30, r1
    mov.l .L_pool_060342E4, r4
    mov #0x13, r7
    mov.l r1, @-r15
    mov.l r3, @-r15
    mov.l r2, @-r15
    mov #0x15, r3
    mov.l .L_draw_picture_060342E8, r2
    mov.l r3, @-r15
    jsr @r2
    mov #0x8, r6
    mov.l .L_records_page_060342EC, r3
    mov #0x17, r5
    mov.l .L_records_course_060342F0, r1
    mov.b @r3, r3
    mov.l .L_pool_060342F4, r0
    mov r3, r2
    shll2 r3
    add r2, r3
    mov.b @r1, r2
    add r2, r3
    mov r3, r2
    shll r3
    add r2, r3
    shll2 r3
    shll r3
    extu.b r3, r3
    add r3, r0
    mov #0x18, r2
    sub r2, r15
    mov.l @r0, r2
    mov.l r2, @r15
    mov.l @(4, r0), r2
    mov.l r2, @(4, r15)
    mov.l @(8, r0), r2
    mov.l r2, @(8, r15)
    mov.l @(12, r0), r2
    mov.l r2, @(12, r15)
    mov.l @(16, r0), r2
    mov.l r2, @(16, r15)
    mov.l @(20, r0), r2
    mov.l r2, @(20, r15)
    bsr draw_best_lap
    mov #0x6, r4
    add #0x28, r15
    mov #0x5, r2
    bra .L_060343F2
    mov.b r2, @r11
.L_06034266:
    tst r9, r9
    bt .L_0603429C
    mov.w .L_wpool_060342D8, r3
    cmp/gt r3, r6
    bt .L_06034274
    bra .L_060343F2
    nop
.L_06034274:
    mov.l .L_pool_060342F8, r1
    mov #0x1, r6
    mov r6, r5
    jsr @r1
    mov #0x0, r4
    mov #0x2, r3
    mov.l .L_pool_060342FC, r2
    mov r13, r4
    mov.b r3, @r11
    add #0x10, r15
    lds.l @r15+, macl
    lds.l @r15+, pr
    mov.l @r15+, r8
    mov.l @r15+, r9
    mov.l @r15+, r10
    mov.l @r15+, r11
    mov.l @r15+, r12
    mov.l @r15+, r13
    jmp @r2
    mov.l @r15+, r14
.L_0603429C:
    mov.l @r15, r0
    tst r0, r0
    bf .L_060342A6
    bra .L_060343F2
    nop
.L_060342A6:
    mov #0x68, r3
    cmp/ge r3, r6
    bf .L_060342B0
    bra .L_060343F2
    nop
.L_060342B0:
    mov.l .L_pool_060342F8, r1
    mov #0x1, r6
    mov r6, r5
    jsr @r1
    mov #0x0, r4
    mov #0x1, r3
    mov.l .L_pool_060342FC, r2
    mov r13, r4
    mov.b r3, @r11
    add #0x10, r15
    lds.l @r15+, macl
    lds.l @r15+, pr
    mov.l @r15+, r8
    mov.l @r15+, r9
    mov.l @r15+, r10
    mov.l @r15+, r11
    mov.l @r15+, r12
    mov.l @r15+, r13
    jmp @r2
    mov.l @r15+, r14
.L_wpool_060342D8:
    .2byte 0xFF48
    .2byte 0xFFFF
    .balign 4
.L_pool_060342DC:
    .4byte CHARS_TEXT
.L_pool_060342E0:
    .4byte MAP_NBG2
.L_pool_060342E4:
    .4byte REC_FASTEST_LAP_MAP
.L_draw_picture_060342E8:
    .4byte draw_picture
.L_records_page_060342EC:
    .4byte records_page
.L_records_course_060342F0:
    .4byte records_course
.L_pool_060342F4:
    .4byte SHARED_LAP_RECORDS
.L_pool_060342F8:
    .4byte main_play_sound
.L_pool_060342FC:
    .4byte main_add_vblank_routine
.L_06034300:
    mov.w @(4, r5), r0
    extu.w r0, r0
    mov.w .L_wpool_06034408, r3
    tst r3, r0
    bt .L_06034314
    mov #0x1, r6
    mov.l .L_pool_06034414, r2
    mov r6, r5
    jsr @r2
    mov #0x0, r4
.L_06034314:
    mov.w @r14, r3
    add #0x8, r3
    mov.w r3, @r14
    mov.w @r14, r1
    mov.l .L_divide_long_06034418, r3
    jsr @r3
    mov #0x18, r0
    cmp/eq #0x10, r0
    bt/s .L_0603432E
    mov r0, r4
    mov r4, r0
    cmp/eq #-0x8, r0
    bf .L_06034344
.L_0603432E:
    tst r9, r9
    bf .L_06034344
    mov.l @r15, r1
    tst r1, r1
    bf .L_06034344
    mov.w @r14, r3
    add #-0x8, r3
    mov.w r3, @r14
    mov.b r10, @r11
    jsr @r8
    mov r13, r4
.L_06034344:
    mov.w @r14, r2
    mov #0x68, r3
    cmp/gt r3, r2
    bf .L_060343F2
    mov.w @(8, r15), r0
    mov.w r0, @r14
    mov.b r10, @r11
    jsr @r8
    mov r13, r4
    bra .L_060343F2
    nop
.L_0603435A:
    mov.w @(4, r5), r0
    mov.w .L_wpool_0603440A, r3
    extu.w r0, r0
    tst r3, r0
    bt .L_0603436E
    mov.l .L_pool_06034414, r2
    mov #0x1, r6
    mov r6, r5
    jsr @r2
    mov #0x0, r4
.L_0603436E:
    mov.w @r14, r3
    add #-0x8, r3
    mov.w r3, @r14
    mov.w @r14, r1
    mov.l .L_divide_long_06034418, r3
    jsr @r3
    mov #0x18, r0
    tst r0, r0
    bf .L_06034396
    tst r9, r9
    bf .L_06034396
    mov.l @r15, r1
    tst r1, r1
    bf .L_06034396
    mov.w @r14, r2
    add #0x8, r2
    mov.w r2, @r14
    mov.b r10, @r11
    jsr @r8
    mov r13, r4
.L_06034396:
    mov.w @r14, r3
    mov.w .L_wpool_0603440C, r2
    cmp/ge r2, r3
    bt .L_060343F2
    mov.w @(4, r15), r0
    mov.w r0, @r14
    mov.b r10, @r11
    jsr @r8
    mov r13, r4
    bra .L_060343F2
    nop
.L_060343AC:
    mov.w @r12, r3
    add #0xC, r3
    mov.w r3, @r12
    mov.w .L_wpool_0603440E, r4
    mov.w @r12, r2
    extu.w r2, r2
    cmp/ge r4, r2
    bf .L_060343C2
    mov.w r4, @r12
    mov #0x6, r2
    mov.b r2, @r11
.L_060343C2:
    mov #0x0, r5
    mov.l .L_set_window_0603441C, r3
    mov r5, r4
    mov.w @r12, r7
    add #0x10, r15
    mov.w .L_wpool_06034410, r6
    lds.l @r15+, macl
    lds.l @r15+, pr
    mov.l @r15+, r8
    mov.l @r15+, r9
    mov.l @r15+, r10
    mov.l @r15+, r11
    mov.l @r15+, r12
    mov.l @r15+, r13
    jmp @r3
    mov.l @r15+, r14
.L_060343E2:
    mov.l .L_records_page_06034420, r3
    mov.b @r3, r2
    tst r2, r2
    bf .L_060343EE
    bra .L_060343F2
    mov.b r10, @r11
.L_060343EE:
    mov #0x4, r1
    mov.b r1, @r11
.L_060343F2:
    add #0x10, r15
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
.L_wpool_06034408:
    .2byte 0x2000
.L_wpool_0603440A:
    .2byte 0x1000
.L_wpool_0603440C:
    .2byte 0xFF48
.L_wpool_0603440E:
    .2byte 0x01E0
.L_wpool_06034410:
    .2byte 0x02BF
    .2byte 0xFFFF
    .balign 4
.L_pool_06034414:
    .4byte main_play_sound
.L_divide_long_06034418:
    .4byte divide_long
.L_set_window_0603441C:
    .4byte set_window
.L_records_page_06034420:
    .4byte records_page
