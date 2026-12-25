/* draw_records_courses: CCE's 06033D1A-06033E2F
 * Draws the five course names, r4 lit. */
    .global draw_records_courses
draw_records_courses:
    mov.l r14, @-r15
    mov.l r13, @-r15
    mov.l r12, @-r15
    mov.l r11, @-r15
    mov.l r10, @-r15
    sts.l pr, @-r15
    add #-0x10, r15
    mov r15, r14
    add #0x4, r14
    mov r14, r5
    mov r5, r6
    mov.l r5, @r15
    add #0xA, r6
    cmp/hs r6, r5
    bt .L_06033D42
    mov #0x10, r7
.L_06033D3A:
    mov.w r7, @r5
    add #0x2, r5
    cmp/hs r6, r5
    bf .L_06033D3A
.L_06033D42:
    extu.b r4, r5
    mov.l .L_records_cursor_06033DF8, r3
    shll r5
    mov.b @r3, r0
    cmp/eq #0xB, r0
    bf/s .L_06033D56
    add r14, r5
    mov #0x20, r1
    bra .L_06033D5A
    mov.w r1, @r5
.L_06033D56:
    mov #0x0, r0
    mov.w r0, @r5
.L_06033D5A:
    mov #0x3, r11
    mov.l .L_draw_picture_06033E08, r12
    mov #0x4, r7
    mov.l .L_pool_06033E1C, r4
    mov #0x20, r6
    mov.l .L_pool_06033E00, r10
    mov.l .L_pool_06033DFC, r13
    mov.l @r15, r3
    mov.w @r3, r2
    extu.w r2, r2
    mov #0x18, r3
    mov.l r2, @-r15
    mov.l r13, @-r15
    mov.l r11, @-r15
    mov.l r3, @-r15
    jsr @r12
    mov r10, r5
    mov.w @(2, r14), r0
    mov #0x18, r3
    mov.l .L_pool_06033E20, r4
    mov #0x7, r7
    extu.w r0, r0
    mov #0x20, r6
    mov.l r0, @-r15
    mov.l r13, @-r15
    mov.l r11, @-r15
    mov.l r3, @-r15
    jsr @r12
    mov r10, r5
    mov.w @(4, r14), r0
    mov #0x18, r3
    mov.l .L_pool_06033E24, r4
    mov #0xA, r7
    extu.w r0, r0
    mov #0x20, r6
    mov.l r0, @-r15
    mov.l r13, @-r15
    mov.l r11, @-r15
    mov.l r3, @-r15
    jsr @r12
    mov r10, r5
    mov.w @(6, r14), r0
    mov #0x18, r3
    mov.l .L_pool_06033E28, r4
    mov #0xD, r7
    extu.w r0, r0
    mov #0x20, r6
    mov.l r0, @-r15
    mov.l r13, @-r15
    mov.l r11, @-r15
    mov.l r3, @-r15
    jsr @r12
    mov r10, r5
    mov.w @(8, r14), r0
    mov #0x18, r3
    mov.l .L_pool_06033E2C, r4
    mov #0x10, r7
    extu.w r0, r0
    mov #0x20, r6
    mov.l r0, @-r15
    mov.l r13, @-r15
    mov.l r11, @-r15
    mov.l r3, @-r15
    jsr @r12
    mov r10, r5
    add #0x60, r15
    lds.l @r15+, pr
    mov.l @r15+, r10
    mov.l @r15+, r11
    mov.l @r15+, r12
    mov.l @r15+, r13
    rts
    mov.l @r15+, r14
    .balign 4
.L_records_table_step_now_06033DEC:
    .4byte records_table_step_now
.L_sections_page_step_06033DF0:
    .4byte sections_page_step
.L_select_substep_06033DF4:
    .4byte select_substep
.L_records_cursor_06033DF8:
    .4byte records_cursor
.L_pool_06033DFC:
    .4byte CHARS_TEXT
.L_pool_06033E00:
    .4byte MAP_NBG2
.L_pool_06033E04:
    .4byte REC_ARCADE_MAP
.L_draw_picture_06033E08:
    .4byte draw_picture
.L_pool_06033E0C:
    .4byte REC_TIME_ATTACK_MAP
.L_pool_06033E10:
    .4byte REC_NORMAL_MAP
.L_pool_06033E14:
    .4byte REC_GRAND_PRIX_MAP
.L_pool_06033E18:
    .4byte REC_ENDURANCE_MAP
.L_pool_06033E1C:
    .4byte REC_THREE_SEVEN_MAP
.L_pool_06033E20:
    .4byte REC_DINOSAUR_MAP
.L_pool_06033E24:
    .4byte REC_SEA_SIDE_MAP
.L_pool_06033E28:
    .4byte REC_NATIONAL_MAP
.L_pool_06033E2C:
    .4byte REC_DESERT_MAP
