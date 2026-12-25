/* unused_show_course_picture: CCE's 06029DA4-06029FA3
 * Loads the course's STARTn.BIN, shows it and waits 85 ticks; returns 1 when done. r4 not 0 starts
 * over. */
    .global unused_show_course_picture
unused_show_course_picture:
    mov.l r14, @-r15
    exts.b r4, r4
    mov.l r13, @-r15
    mov #0x0, r14
    mov.l r12, @-r15
    tst r4, r4
    mov.l r11, @-r15
    mov.l r10, @-r15
    mov.l r9, @-r15
    mov.l r8, @-r15
    sts.l pr, @-r15
    mov.l .L_picture_step_06029E80, r11
    bt/s .L_06029DC2
    mov r14, r9
    mov.b r14, @r11
.L_06029DC2:
    mov.l .L_picture_wait_ticks_06029E84, r10
    mov.b @r11, r0
    cmp/eq #0x0, r0
    bt/s .L_06029DE0
    mov #0x1, r8
    cmp/eq #0x1, r0
    bf .L_06029DD4
    bra .L_06029F44
    nop
.L_06029DD4:
    cmp/eq #0x2, r0
    bf .L_06029DDC
    bra .L_06029F58
    nop
.L_06029DDC:
    bra .L_06029F5E
    nop
.L_06029DE0:
    mov.l .L_pool_06029E88, r3
    mov #0x2, r6
    mov #0x1, r5
    jsr @r3
    mov #0x0, r4
    mov.l .L_pool_06029E8C, r12
    mov.l .L_pool_06029E90, r13
    mov.l .L_pool_06029E94, r2
    mov.b @r2, r0
    cmp/eq #0x0, r0
    bt .L_06029E0A
    cmp/eq #0x1, r0
    bt .L_06029E10
    cmp/eq #0x2, r0
    bt .L_06029E16
    cmp/eq #0x3, r0
    bt .L_06029E1C
    cmp/eq #0x4, r0
    bt .L_06029E22
    bra .L_06029E2A
    nop
.L_06029E0A:
    mov.l .L_start0_bin_name_06029E98, r4
    bra .L_06029E26
    mov r13, r5
.L_06029E10:
    mov.l .L_start1_bin_name_06029E9C, r4
    bra .L_06029E26
    mov r13, r5
.L_06029E16:
    mov.l .L_start2_bin_name_06029EA0, r4
    bra .L_06029E26
    mov r13, r5
.L_06029E1C:
    mov.l .L_start3_bin_name_06029EA4, r4
    bra .L_06029E26
    mov r13, r5
.L_06029E22:
    mov r13, r5
    mov.l .L_start4_bin_name_06029EA8, r4
.L_06029E26:
    jsr @r12
    nop
.L_06029E2A:
    mov.l .L_pool_06029EAC, r2
    mov.l .L_pool_06029EB0, r3
    mov.w r2, @r3
    mov.l .L_pool_06029EB4, r1
    mov.w r8, @r1
    mov.l .L_pool_06029E94, r2
    mov.b @r2, r0
    cmp/eq #0x0, r0
    bt .L_06029E50
    cmp/eq #0x1, r0
    bt .L_06029E5C
    cmp/eq #0x2, r0
    bt .L_06029E68
    cmp/eq #0x3, r0
    bt .L_06029E74
    cmp/eq #0x4, r0
    bt .L_06029EF8
    bra .L_06029F02
    nop
.L_06029E50:
    mov.l .L_pool_06029EB8, r4
    mov.l .L_pool_06029EBC, r13
    mov.l .L_pool_06029EC0, r3
    mov.l .L_pool_06029EC4, r12
    bra .L_06029F02
    mov.l @r3, r6
.L_06029E5C:
    mov.l .L_pool_06029EC8, r4
    mov.l .L_pool_06029ECC, r13
    mov.l .L_pool_06029ED0, r3
    mov.l .L_pool_06029ED4, r12
    bra .L_06029F02
    mov.l @r3, r6
.L_06029E68:
    mov.l .L_pool_06029ED8, r4
    mov.l .L_pool_06029EDC, r13
    mov.l .L_pool_06029EE0, r3
    mov.l .L_pool_06029EE4, r12
    bra .L_06029F02
    mov.l @r3, r6
.L_06029E74:
    mov.l .L_pool_06029EE8, r4
    mov.l .L_pool_06029EEC, r13
    mov.l .L_pool_06029EF0, r3
    mov.l .L_pool_06029EF4, r12
    bra .L_06029F02
    mov.l @r3, r6
    .balign 4
.L_picture_step_06029E80:
    .4byte picture_step
.L_picture_wait_ticks_06029E84:
    .4byte picture_wait_ticks
.L_pool_06029E88:
    .4byte main_play_sound
.L_pool_06029E8C:
    .4byte main_load_file
.L_pool_06029E90:
    .4byte START_PICTURE
.L_pool_06029E94:
    .4byte SHARED_COURSE
.L_start0_bin_name_06029E98:
    .4byte start0_bin_name
.L_start1_bin_name_06029E9C:
    .4byte start1_bin_name
.L_start2_bin_name_06029EA0:
    .4byte start2_bin_name
.L_start3_bin_name_06029EA4:
    .4byte start3_bin_name
.L_start4_bin_name_06029EA8:
    .4byte start4_bin_name
.L_pool_06029EAC:
    .4byte 0x00008001
.L_pool_06029EB0:
    .4byte VDP2_TVMD
.L_pool_06029EB4:
    .4byte VDP2_BGON
.L_pool_06029EB8:
    .4byte START_PICTURE
.L_pool_06029EBC:
    .4byte START0_MAP
.L_pool_06029EC0:
    .4byte START0_SIZE
.L_pool_06029EC4:
    .4byte START0_COLOURS
.L_pool_06029EC8:
    .4byte START_PICTURE
.L_pool_06029ECC:
    .4byte START1_MAP
.L_pool_06029ED0:
    .4byte START1_SIZE
.L_pool_06029ED4:
    .4byte START1_COLOURS
.L_pool_06029ED8:
    .4byte START_PICTURE
.L_pool_06029EDC:
    .4byte START2_MAP
.L_pool_06029EE0:
    .4byte START2_SIZE
.L_pool_06029EE4:
    .4byte START2_COLOURS
.L_pool_06029EE8:
    .4byte START_PICTURE
.L_pool_06029EEC:
    .4byte START3_MAP
.L_pool_06029EF0:
    .4byte START3_SIZE
.L_pool_06029EF4:
    .4byte START3_COLOURS
.L_06029EF8:
    mov.l .L_pool_06029F78, r4
    mov.l .L_pool_06029F7C, r13
    mov.l .L_pool_06029F80, r3
    mov.l @r3, r6
    mov.l .L_pool_06029F84, r12
.L_06029F02:
    mov.l .L_pool_06029F88, r5
    mov.l .L_copy_bytes_06029F8C, r3
    jsr @r3
    mov.w r14, @r10
    mov #0x1C, r1
    mov.w .L_wpool_06029F72, r2
    mov r14, r6
    mov.l .L_pool_06029F88, r3
    mov r14, r5
    mov.l r2, @-r15
    mov.l r3, @-r15
    mov.l r1, @-r15
    mov #0x2C, r3
    mov.l .L_pool_06029F90, r2
    mov r3, r7
    mov.l r3, @-r15
    mov.l r14, @-r15
    mov.l r14, @-r15
    mov.l r2, @-r15
    mov.l .L_put_map_box_256_06029F94, r3
    jsr @r3
    mov r13, r4
    add #0x1C, r15
    mov.w .L_wpool_06029F74, r6
    mov.w .L_wpool_06029F72, r5
    mov.l .L_load_colours_06029F98, r2
    jsr @r2
    mov r12, r4
    mov.l .L_start_fade_in_06029F9C, r3
    jsr @r3
    mov.b r8, @r11
    bra .L_06029F5E
    nop
.L_06029F44:
    mov.w @r10, r3
    add #0x1, r3
    mov.w r3, @r10
    mov.w @r10, r0
    extu.w r0, r0
    cmp/eq #0x55, r0
    bf .L_06029F5E
    mov #0x2, r2
    bra .L_06029F5E
    mov.b r2, @r11
.L_06029F58:
    mov.l .L_pool_06029FA0, r2
    jsr @r2
    mov r8, r9
.L_06029F5E:
    mov r9, r0
    lds.l @r15+, pr
    mov.l @r15+, r8
    mov.l @r15+, r9
    mov.l @r15+, r10
    mov.l @r15+, r11
    mov.l @r15+, r12
    mov.l @r15+, r13
    rts
    mov.l @r15+, r14
.L_wpool_06029F72:
    .2byte 0x0200
.L_wpool_06029F74:
    .2byte 0x0100
    .2byte 0xFFFF
    .balign 4
.L_pool_06029F78:
    .4byte START_PICTURE
.L_pool_06029F7C:
    .4byte START4_MAP
.L_pool_06029F80:
    .4byte START4_SIZE
.L_pool_06029F84:
    .4byte START4_COLOURS
.L_pool_06029F88:
    .4byte CHARS_BACK
.L_copy_bytes_06029F8C:
    .4byte copy_bytes
.L_pool_06029F90:
    .4byte MAP_NBG0
.L_put_map_box_256_06029F94:
    .4byte put_map_box_256
.L_load_colours_06029F98:
    .4byte load_colours
.L_start_fade_in_06029F9C:
    .4byte start_fade_in
.L_pool_06029FA0:
    .4byte main_clear_vblank_routines
