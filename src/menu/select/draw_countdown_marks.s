/* draw_countdown_marks: CCE's 0602D420-0602D4B7
 * Draws the blinking marks beside the countdown. */
    .global draw_countdown_marks
draw_countdown_marks:
    sts.l pr, @-r15
    mov #0x7, r1
    mov.l .L_pool_0602D4A0, r5
    mov #0x4, r7
    mov.l .L_pool_0602D4AC, r4
    mov.w .L_wpool_0602D466, r3
    mov.l .L_pool_0602D4A8, r2
    mov.l r3, @-r15
    mov.l r2, @-r15
    mov #0x3, r3
    mov.l r1, @-r15
    mov.l r3, @-r15
    mov.l .L_draw_picture_0602D4B0, r2
    jsr @r2
    mov #0x43, r6
    mov #0x7, r1
    mov.l .L_pool_0602D4A0, r5
    mov #0x4, r7
    mov.l .L_pool_0602D4B4, r4
    mov.w .L_wpool_0602D466, r3
    mov.l .L_pool_0602D4A8, r2
    mov.l r3, @-r15
    mov.l r2, @-r15
    mov #0x3, r3
    mov.l r1, @-r15
    mov.l r3, @-r15
    mov.l .L_draw_picture_0602D4B0, r2
    jsr @r2
    mov #0x50, r6
    add #0x20, r15
    lds.l @r15+, pr
    rts
    nop
.L_wpool_0602D462:
    .2byte 0x0200
.L_wpool_0602D464:
    .2byte 0x0100
.L_wpool_0602D466:
    .2byte 0x00F0
    .balign 4
.L_pool_0602D468:
    .4byte START_PICTURE
.L_pool_0602D46C:
    .4byte START4_MAP
.L_pool_0602D470:
    .4byte START4_SIZE
.L_pool_0602D474:
    .4byte START4_COLOURS
.L_pool_0602D478:
    .4byte CHARS_BACK
.L_copy_bytes_0602D47C:
    .4byte copy_bytes
.L_pool_0602D480:
    .4byte MAP_NBG0
.L_put_map_box_256_0602D484:
    .4byte put_map_box_256
.L_load_colours_0602D488:
    .4byte load_colours
.L_start_fade_in_0602D48C:
    .4byte start_fade_in
.L_pool_0602D490:
    .4byte main_clear_vblank_routines
.L_load_records_0602D494:
    .4byte load_records
.L_set_race_layouts_0602D498:
    .4byte set_race_layouts
.L_rows_to_settings_0602D49C:
    .4byte rows_to_settings
.L_pool_0602D4A0:
    .4byte MAP_NBG2
.L_clear_box_0602D4A4:
    .4byte clear_box
.L_pool_0602D4A8:
    .4byte CHARS_DIGITS
.L_pool_0602D4AC:
    .4byte XBAND_BRACKET_LEFT_MAP
.L_draw_picture_0602D4B0:
    .4byte draw_picture
.L_pool_0602D4B4:
    .4byte XBAND_BRACKET_RIGHT_MAP
