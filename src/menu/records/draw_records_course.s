/* draw_records_course: CCE's 0603449A-060345D5
 * Draws the picture of the course on the records screen. */
    .global draw_records_course
draw_records_course:
    mov.l r14, @-r15
    mov.l r13, @-r15
    mov.l r12, @-r15
    mov.l r11, @-r15
    mov.l r10, @-r15
    sts.l pr, @-r15
    mov.w .L_wpool_06034538, r12
    mov.l .L_pool_06034548, r13
    mov r12, r6
    mov.l .L_fill_map_char_06034550, r3
    mov.l .L_pool_0603454C, r14
    mov r14, r5
    jsr @r3
    mov r13, r4
    mov.l .L_put_box_256_06034554, r10
    mov.l .L_copy_bytes_06034558, r11
    mov.l .L_records_course_0603455C, r0
    mov.b @r0, r0
    extu.b r0, r0
    cmp/eq #0x0, r0
    bt .L_060344D8
    cmp/eq #0x1, r0
    bt .L_06034518
    cmp/eq #0x2, r0
    bt .L_060345A4
    cmp/eq #0x3, r0
    bt .L_060344F8
    cmp/eq #0x4, r0
    bt .L_06034584
    bra .L_060345C8
    nop
.L_060344D8:
    mov.l .L_pool_06034560, r3
    mov.l @r3, r6
    mov.l .L_pool_06034564, r4
    jsr @r11
    mov r14, r5
    mov #0xD, r2
    mov.l .L_pool_06034568, r4
    mov #0x16, r3
    mov.l r12, @-r15
    mov #0x20, r7
    mov.l r14, @-r15
    mov #0x13, r6
    mov.l r2, @-r15
    mov.l r3, @-r15
    bra .L_060345C2
    mov r13, r5
.L_060344F8:
    mov.l .L_pool_0603456C, r3
    mov.l @r3, r6
    mov.l .L_pool_06034570, r4
    jsr @r11
    mov r14, r5
    mov #0xB, r2
    mov.l .L_pool_06034574, r4
    mov #0x16, r3
    mov.l r12, @-r15
    mov #0x21, r7
    mov.l r14, @-r15
    mov #0x13, r6
    mov.l r2, @-r15
    mov.l r3, @-r15
    bra .L_060345C2
    mov r13, r5
.L_06034518:
    mov.l .L_pool_06034578, r3
    mov.l @r3, r6
    mov.l .L_pool_0603457C, r4
    jsr @r11
    mov r14, r5
    mov #0x10, r2
    mov.l .L_pool_06034580, r4
    mov #0x16, r3
    mov.l r12, @-r15
    mov #0x1F, r7
    mov.l r14, @-r15
    mov #0x13, r6
    mov.l r2, @-r15
    mov.l r3, @-r15
    bra .L_060345C2
    mov r13, r5
.L_wpool_06034538:
    .2byte 0x0200
    .2byte 0xFFFF
    .balign 4
.L_menu_ticks_0603453C:
    .4byte menu_ticks
.L_records_cycles_1_06034540:
    .4byte records_cycles_1
.L_set_cycled_colour_06034544:
    .4byte set_cycled_colour
.L_pool_06034548:
    .4byte MAP_NBG1
.L_pool_0603454C:
    .4byte CHARS_PICTURE
.L_fill_map_char_06034550:
    .4byte fill_map_char
.L_put_box_256_06034554:
    .4byte put_box_256
.L_copy_bytes_06034558:
    .4byte copy_bytes
.L_records_course_0603455C:
    .4byte records_course
.L_pool_06034560:
    .4byte REC_THREE_SEVEN_PICTURE_SIZE
.L_pool_06034564:
    .4byte REC_THREE_SEVEN_PICTURE_CHARS
.L_pool_06034568:
    .4byte REC_THREE_SEVEN_PICTURE_MAP
.L_pool_0603456C:
    .4byte REC_NATIONAL_PICTURE_SIZE
.L_pool_06034570:
    .4byte REC_NATIONAL_PICTURE_CHARS
.L_pool_06034574:
    .4byte REC_NATIONAL_PICTURE_MAP
.L_pool_06034578:
    .4byte REC_DINOSAUR_PICTURE_SIZE
.L_pool_0603457C:
    .4byte REC_DINOSAUR_PICTURE_CHARS
.L_pool_06034580:
    .4byte REC_DINOSAUR_PICTURE_MAP
.L_06034584:
    mov.l .L_pool_060346C4, r3
    mov.l @r3, r6
    mov.l .L_pool_060346C8, r4
    jsr @r11
    mov r14, r5
    mov #0xF, r2
    mov.l .L_pool_060346CC, r4
    mov #0x16, r3
    mov.l r12, @-r15
    mov #0x1F, r7
    mov.l r14, @-r15
    mov #0x13, r6
    mov.l r2, @-r15
    mov.l r3, @-r15
    bra .L_060345C2
    mov r13, r5
.L_060345A4:
    mov.l .L_pool_060346D0, r3
    mov.l @r3, r6
    mov.l .L_pool_060346D4, r4
    jsr @r11
    mov r14, r5
    mov #0x12, r2
    mov.l .L_pool_060346D8, r4
    mov #0x13, r3
    mov.l r12, @-r15
    mov #0x1D, r7
    mov.l r14, @-r15
    mov #0x14, r6
    mov.l r2, @-r15
    mov r13, r5
    mov.l r3, @-r15
.L_060345C2:
    jsr @r10
    nop
    add #0x10, r15
.L_060345C8:
    lds.l @r15+, pr
    mov.l @r15+, r10
    mov.l @r15+, r11
    mov.l @r15+, r12
    mov.l @r15+, r13
    rts
    mov.l @r15+, r14
