/* show_course_picture: CCE's 06036B00-06036CFF
 * Loads the course's STARTn.BIN, shows it and waits 85 ticks; returns 1 when done. r4 not 0 starts
 * over. */
    .global show_course_picture
show_course_picture:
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
    mov.l .L_picture_step_06036BDC, r11
    bt/s .L_06036B1E
    mov r14, r9
    mov.b r14, @r11
.L_06036B1E:
    mov.l .L_picture_wait_ticks_06036BE0, r10
    mov.b @r11, r0
    cmp/eq #0x0, r0
    bt/s .L_06036B3C
    mov #0x1, r8
    cmp/eq #0x1, r0
    bf .L_06036B30
    bra .L_06036CA0
    nop
.L_06036B30:
    cmp/eq #0x2, r0
    bf .L_06036B38
    bra .L_06036CB4
    nop
.L_06036B38:
    bra .L_06036CBA
    nop
.L_06036B3C:
    mov.l .L_pool_06036BE4, r3
    mov #0x2, r6
    mov #0x1, r5
    jsr @r3
    mov #0x0, r4
    mov.l .L_pool_06036BE8, r12
    mov.l .L_pool_06036BEC, r13
    mov.l .L_pool_06036BF0, r2
    mov.b @r2, r0
    cmp/eq #0x0, r0
    bt .L_06036B66
    cmp/eq #0x1, r0
    bt .L_06036B6C
    cmp/eq #0x2, r0
    bt .L_06036B72
    cmp/eq #0x3, r0
    bt .L_06036B78
    cmp/eq #0x4, r0
    bt .L_06036B7E
    bra .L_06036B86
    nop
.L_06036B66:
    mov.l .L_start0_bin_name_1844_06036BF4, r4
    bra .L_06036B82
    mov r13, r5
.L_06036B6C:
    mov.l .L_start1_bin_name_1850_06036BF8, r4
    bra .L_06036B82
    mov r13, r5
.L_06036B72:
    mov.l .L_start2_bin_name_185C_06036BFC, r4
    bra .L_06036B82
    mov r13, r5
.L_06036B78:
    mov.l .L_start3_bin_name_1868_06036C00, r4
    bra .L_06036B82
    mov r13, r5
.L_06036B7E:
    mov r13, r5
    mov.l .L_start4_bin_name_1874_06036C04, r4
.L_06036B82:
    jsr @r12
    nop
.L_06036B86:
    mov.l .L_pool_06036C08, r2
    mov.l .L_pool_06036C0C, r3
    mov.w r2, @r3
    mov.l .L_pool_06036C10, r1
    mov.w r8, @r1
    mov.l .L_pool_06036BF0, r2
    mov.b @r2, r0
    cmp/eq #0x0, r0
    bt .L_06036BAC
    cmp/eq #0x1, r0
    bt .L_06036BB8
    cmp/eq #0x2, r0
    bt .L_06036BC4
    cmp/eq #0x3, r0
    bt .L_06036BD0
    cmp/eq #0x4, r0
    bt .L_06036C54
    bra .L_06036C5E
    nop
.L_06036BAC:
    mov.l .L_pool_06036C14, r4
    mov.l .L_pool_06036C18, r13
    mov.l .L_pool_06036C1C, r3
    mov.l .L_pool_06036C20, r12
    bra .L_06036C5E
    mov.l @r3, r6
.L_06036BB8:
    mov.l .L_pool_06036C24, r4
    mov.l .L_pool_06036C28, r13
    mov.l .L_pool_06036C2C, r3
    mov.l .L_pool_06036C30, r12
    bra .L_06036C5E
    mov.l @r3, r6
.L_06036BC4:
    mov.l .L_pool_06036C34, r4
    mov.l .L_pool_06036C38, r13
    mov.l .L_pool_06036C3C, r3
    mov.l .L_pool_06036C40, r12
    bra .L_06036C5E
    mov.l @r3, r6
.L_06036BD0:
    mov.l .L_pool_06036C44, r4
    mov.l .L_pool_06036C48, r13
    mov.l .L_pool_06036C4C, r3
    mov.l .L_pool_06036C50, r12
    bra .L_06036C5E
    mov.l @r3, r6
    .balign 4
.L_picture_step_06036BDC:
    .4byte picture_step
.L_picture_wait_ticks_06036BE0:
    .4byte picture_wait_ticks
.L_pool_06036BE4:
    .4byte main_play_sound
.L_pool_06036BE8:
    .4byte main_load_file
.L_pool_06036BEC:
    .4byte START_PICTURE
.L_pool_06036BF0:
    .4byte SHARED_COURSE
.L_start0_bin_name_1844_06036BF4:
    .4byte start0_bin_name_1844
.L_start1_bin_name_1850_06036BF8:
    .4byte start1_bin_name_1850
.L_start2_bin_name_185C_06036BFC:
    .4byte start2_bin_name_185C
.L_start3_bin_name_1868_06036C00:
    .4byte start3_bin_name_1868
.L_start4_bin_name_1874_06036C04:
    .4byte start4_bin_name_1874
.L_pool_06036C08:
    .4byte 0x00008001
.L_pool_06036C0C:
    .4byte VDP2_TVMD
.L_pool_06036C10:
    .4byte VDP2_BGON
.L_pool_06036C14:
    .4byte START_PICTURE
.L_pool_06036C18:
    .4byte START0_MAP
.L_pool_06036C1C:
    .4byte START0_SIZE
.L_pool_06036C20:
    .4byte START0_COLOURS
.L_pool_06036C24:
    .4byte START_PICTURE
.L_pool_06036C28:
    .4byte START1_MAP
.L_pool_06036C2C:
    .4byte START1_SIZE
.L_pool_06036C30:
    .4byte START1_COLOURS
.L_pool_06036C34:
    .4byte START_PICTURE
.L_pool_06036C38:
    .4byte START2_MAP
.L_pool_06036C3C:
    .4byte START2_SIZE
.L_pool_06036C40:
    .4byte START2_COLOURS
.L_pool_06036C44:
    .4byte START_PICTURE
.L_pool_06036C48:
    .4byte START3_MAP
.L_pool_06036C4C:
    .4byte START3_SIZE
.L_pool_06036C50:
    .4byte START3_COLOURS
.L_06036C54:
    mov.l .L_pool_06036CD4, r4
    mov.l .L_pool_06036CD8, r13
    mov.l .L_pool_06036CDC, r3
    mov.l @r3, r6
    mov.l .L_pool_06036CE0, r12
.L_06036C5E:
    mov.l .L_pool_06036CE4, r5
    mov.l .L_copy_bytes_06036CE8, r3
    jsr @r3
    mov.w r14, @r10
    mov #0x1C, r1
    mov.w .L_wpool_06036CCE, r2
    mov r14, r6
    mov.l .L_pool_06036CE4, r3
    mov r14, r5
    mov.l r2, @-r15
    mov.l r3, @-r15
    mov.l r1, @-r15
    mov #0x2C, r3
    mov.l .L_pool_06036CEC, r2
    mov r3, r7
    mov.l r3, @-r15
    mov.l r14, @-r15
    mov.l r14, @-r15
    mov.l r2, @-r15
    mov.l .L_put_map_box_256_06036CF0, r3
    jsr @r3
    mov r13, r4
    add #0x1C, r15
    mov.w .L_wpool_06036CD0, r6
    mov.w .L_wpool_06036CCE, r5
    mov.l .L_load_colours_06036CF4, r2
    jsr @r2
    mov r12, r4
    mov.l .L_start_fade_in_06036CF8, r3
    jsr @r3
    mov.b r8, @r11
    bra .L_06036CBA
    nop
.L_06036CA0:
    mov.w @r10, r3
    add #0x1, r3
    mov.w r3, @r10
    mov.w @r10, r0
    extu.w r0, r0
    cmp/eq #0x55, r0
    bf .L_06036CBA
    mov #0x2, r2
    bra .L_06036CBA
    mov.b r2, @r11
.L_06036CB4:
    mov.l .L_pool_06036CFC, r2
    jsr @r2
    mov r8, r9
.L_06036CBA:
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
.L_wpool_06036CCE:
    .2byte 0x0200
.L_wpool_06036CD0:
    .2byte 0x0100
    .2byte 0xFFFF
    .balign 4
.L_pool_06036CD4:
    .4byte START_PICTURE
.L_pool_06036CD8:
    .4byte START4_MAP
.L_pool_06036CDC:
    .4byte START4_SIZE
.L_pool_06036CE0:
    .4byte START4_COLOURS
.L_pool_06036CE4:
    .4byte CHARS_BACK
.L_copy_bytes_06036CE8:
    .4byte copy_bytes
.L_pool_06036CEC:
    .4byte MAP_NBG0
.L_put_map_box_256_06036CF0:
    .4byte put_map_box_256
.L_load_colours_06036CF4:
    .4byte load_colours
.L_start_fade_in_06036CF8:
    .4byte start_fade_in
.L_pool_06036CFC:
    .4byte main_clear_vblank_routines
