/* draw_course_name: CCE's 06029F68-0602A01F
 * Draws the course's name, 64 x 3 cells, at the top. */
    .global draw_course_name
draw_course_name:
    sts.l pr, @-r15
    mov.l .L_pool_0602A000, r3
    mov.b @r3, r0
    cmp/eq #0x0, r0
    bt .L_06029F86
    cmp/eq #0x1, r0
    bt .L_06029F8C
    cmp/eq #0x2, r0
    bt .L_06029F92
    cmp/eq #0x3, r0
    bt .L_06029F98
    cmp/eq #0x4, r0
    bt .L_06029F9E
    bra .L_06029FA0
    nop
.L_06029F86:
    mov.l .L_pool_0602A00C, r4
    bra .L_06029FA0
    nop
.L_06029F8C:
    mov.l .L_pool_0602A010, r4
    bra .L_06029FA0
    nop
.L_06029F92:
    mov.l .L_pool_0602A014, r4
    bra .L_06029FA0
    nop
.L_06029F98:
    mov.l .L_pool_0602A018, r4
    bra .L_06029FA0
    nop
.L_06029F9E:
    mov.l .L_pool_0602A01C, r4
.L_06029FA0:
    mov.l .L_pool_06029FF4, r2
    mov #0x3, r1
    mov.l .L_pool_06029FDC, r5
    mov #0x0, r3
    mov.l r3, @-r15
    mov #0xA, r7
    mov.l r2, @-r15
    mov #0x40, r3
    mov.l r1, @-r15
    mov.l r3, @-r15
    mov.l .L_draw_picture_06029FFC, r2
    jsr @r2
    mov #0xC, r6
    add #0x10, r15
    lds.l @r15+, pr
    rts
    nop
    .2byte 0xFFFF
    .balign 4
.L_pool_06029FC4:
    .4byte NAMED_HORSE_1_SIZE
.L_pool_06029FC8:
    .4byte NAMED_HORSE_1_CHARS
.L_pool_06029FCC:
    .4byte NAMED_HORSE_1_MAP
.L_pool_06029FD0:
    .4byte NAMED_HORSE_2_SIZE
.L_pool_06029FD4:
    .4byte NAMED_HORSE_2_CHARS
.L_pool_06029FD8:
    .4byte NAMED_HORSE_2_MAP
.L_pool_06029FDC:
    .4byte MAP_NBG2
.L_pool_06029FE0:
    .4byte SHARED_LAPS_DONE
.L_pool_06029FE4:
    .4byte SHARED_NEW_LAP
.L_draw_time_06029FE8:
    .4byte draw_time
.L_no_time_text_06029FEC:
    .4byte no_time_text
.L_draw_text_06029FF0:
    .4byte draw_text
.L_pool_06029FF4:
    .4byte CHARS_TEXT
.L_pool_06029FF8:
    .4byte NAMED_BEST_LAP_MAP
.L_draw_picture_06029FFC:
    .4byte draw_picture
.L_pool_0602A000:
    .4byte SHARED_COURSE
.L_course_sections_0602A004:
    .4byte course_sections
.L_pool_0602A008:
    .4byte SHARED_TOP_LAP
.L_pool_0602A00C:
    .4byte NAMED_THREE_SEVEN_MAP
.L_pool_0602A010:
    .4byte NAMED_DINOSAUR_MAP
.L_pool_0602A014:
    .4byte NAMED_SEA_SIDE_MAP
.L_pool_0602A018:
    .4byte NAMED_NATIONAL_MAP
.L_pool_0602A01C:
    .4byte NAMED_DESERT_MAP
