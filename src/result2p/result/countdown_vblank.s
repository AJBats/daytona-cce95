/* countdown_vblank: CCE's 06028E5A-06028F87
 * VBlank routine: counts time_left down and draws the seconds in two digits. */
    .global countdown_vblank
countdown_vblank:
    mov.l r14, @-r15
    mov.l r13, @-r15
    mov.l r12, @-r15
    mov.l r11, @-r15
    mov.l r10, @-r15
    sts.l pr, @-r15
    mov.l .L_time_left_06028F08, r4
    mov.w @r4, r3
    add #-0x1, r3
    mov.w r3, @r4
    add #0x1, r3
    exts.w r3, r3
    tst r3, r3
    bf .L_06028E7A
    mov #0x0, r2
    mov.w r2, @r4
.L_06028E7A:
    mov.w @r4, r1
    mov.l .L_pool_06028F0C, r3
    jsr @r3
    mov #0x3C, r0
    mov r0, r14
    mov.l .L_countdown_column_06028F10, r10
    mov.l .L_pool_06028EE8, r11
    mov.w .L_wpool_06028EC8, r2
    mov.l r2, @-r15
    mov.l r11, @-r15
    mov.l .L_pool_06028F14, r3
    mov.b @r10, r6
    mov.b @r3, r7
    mov.b @r3, r5
    add #0x7, r7
    mov.l .L_fill_box_06028F18, r1
    add #0xB, r6
    jsr @r1
    mov.b @r10, r4
    mov.w .L_wpool_06028ECA, r3
    mov #0x8, r1
    mov.w .L_wpool_06028ECC, r2
    add #0x8, r15
    mov.l r3, @-r15
    mov #0xA, r12
    mov.l r2, @-r15
    mov #0x14, r3
    mov.l r1, @-r15
    cmp/ge r12, r14
    mov #0x6, r13
    mov.l r13, @-r15
    bt/s .L_06028F1C
    mov.l r3, @-r15
    mov.l .L_countdown_column_06028F10, r2
    mov.b @r2, r0
    add #0x3, r0
    bra .L_06028F24
    mov.l r0, @-r15
.L_wpool_06028EC6:
    .2byte 0x01C0
.L_wpool_06028EC8:
    .2byte 0x1DE0
.L_wpool_06028ECA:
    .2byte 0x0190
.L_wpool_06028ECC:
    .2byte 0x1E00
    .2byte 0xFFFF
    .balign 4
.L_link_error_pictures_06028ED0:
    .4byte link_error_pictures
.L_pool_06028ED4:
    .4byte 0x25F80000
.L_pool_06028ED8:
    .4byte 0x25F80020
.L_pool_06028EDC:
    .4byte 0x25F8003A
.L_pool_06028EE0:
    .4byte 0x0001B960
.L_copy_to_vram_06028EE4:
    .4byte copy_to_vram
.L_pool_06028EE8:
    .4byte 0x25E24000
.L_put_box_06028EEC:
    .4byte put_box
.L_DAT_06099DD0_06028EF0:
    .4byte DAT_06099DD0
.L_load_colours_06028EF4:
    .4byte load_colours
.L_pool_06028EF8:
    .4byte 0x00008001
.L_pool_06028EFC:
    .4byte program_end + 0x7C
.L_laps_scroll_06028F00:
    .4byte laps_scroll
.L_set_nbg1_scroll_06028F04:
    .4byte set_nbg1_scroll
.L_time_left_06028F08:
    .4byte time_left
.L_pool_06028F0C:
    .4byte main_divide_long
.L_countdown_column_06028F10:
    .4byte countdown_column
.L_pool_06028F14:
    .4byte program_end + 0x8D
.L_fill_box_06028F18:
    .4byte fill_box
.L_06028F1C:
    mov.l .L_countdown_column_06028F94, r0
    mov.b @r0, r2
    add #0x6, r2
    mov.l r2, @-r15
.L_06028F24:
    mov.l r11, @-r15
    mov r13, r7
    mov.l .L_divide_long_06028F98, r2
    mov #0x0, r6
    mov r6, r5
    mov r14, r1
    jsr @r2
    mov r12, r0
    mov.l .L_put_box_06028FA0, r3
    mov r0, r4
    mov.l .L_countdown_digits_06028F9C, r0
    shll2 r4
    jsr @r3
    mov.l @(r0, r4), r4
    cmp/ge r12, r14
    bf/s .L_06028F7A
    add #0x1C, r15
    mov #0x8, r1
    mov.w .L_wpool_06028F90, r3
    mov r13, r7
    mov.w .L_wpool_06028F92, r2
    mov #0x0, r6
    mov.l r3, @-r15
    mov r6, r5
    mov.l r2, @-r15
    mov #0x14, r3
    mov.l r1, @-r15
    mov r14, r1
    mov.l r13, @-r15
    mov.l r3, @-r15
    mov.b @r10, r2
    mov.l r2, @-r15
    mov.l r11, @-r15
    mov.l .L_pool_06028FA4, r2
    jsr @r2
    mov r12, r0
    mov.l .L_put_box_06028FA0, r2
    mov r0, r4
    mov.l .L_countdown_digits_06028F9C, r0
    shll2 r4
    jsr @r2
    mov.l @(r0, r4), r4
    add #0x1C, r15
.L_06028F7A:
    lds.l @r15+, pr
    mov.l @r15+, r10
    mov.l @r15+, r11
    mov.l @r15+, r12
    mov.l @r15+, r13
    rts
    mov.l @r15+, r14
