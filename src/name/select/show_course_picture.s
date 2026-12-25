/* show_course_picture: CCE's 0602B590-0602B78F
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
    mov.l .L_picture_step_0602B66C, r11
    bt/s .L_0602B5AE
    mov r14, r9
    mov.b r14, @r11
.L_0602B5AE:
    mov.l .L_picture_wait_ticks_0602B670, r10
    mov.b @r11, r0
    cmp/eq #0x0, r0
    bt/s .L_0602B5CC
    mov #0x1, r8
    cmp/eq #0x1, r0
    bf .L_0602B5C0
    bra .L_0602B730
    nop
.L_0602B5C0:
    cmp/eq #0x2, r0
    bf .L_0602B5C8
    bra .L_0602B744
    nop
.L_0602B5C8:
    bra .L_0602B74A
    nop
.L_0602B5CC:
    mov.l .L_pool_0602B674, r3
    mov #0x2, r6
    mov #0x1, r5
    jsr @r3
    mov #0x0, r4
    mov.l .L_pool_0602B678, r12
    mov.l .L_pool_0602B67C, r13
    mov.l .L_pool_0602B680, r2
    mov.b @r2, r0
    cmp/eq #0x0, r0
    bt .L_0602B5F6
    cmp/eq #0x1, r0
    bt .L_0602B5FC
    cmp/eq #0x2, r0
    bt .L_0602B602
    cmp/eq #0x3, r0
    bt .L_0602B608
    cmp/eq #0x4, r0
    bt .L_0602B60E
    bra .L_0602B616
    nop
.L_0602B5F6:
    mov.l .L_start0_bin_name_0602B684, r4
    bra .L_0602B612
    mov r13, r5
.L_0602B5FC:
    mov.l .L_start1_bin_name_0602B688, r4
    bra .L_0602B612
    mov r13, r5
.L_0602B602:
    mov.l .L_start2_bin_name_0602B68C, r4
    bra .L_0602B612
    mov r13, r5
.L_0602B608:
    mov.l .L_start3_bin_name_0602B690, r4
    bra .L_0602B612
    mov r13, r5
.L_0602B60E:
    mov r13, r5
    mov.l .L_start4_bin_name_0602B694, r4
.L_0602B612:
    jsr @r12
    nop
.L_0602B616:
    mov.l .L_pool_0602B698, r2
    mov.l .L_pool_0602B69C, r3
    mov.w r2, @r3
    mov.l .L_pool_0602B6A0, r1
    mov.w r8, @r1
    mov.l .L_pool_0602B680, r2
    mov.b @r2, r0
    cmp/eq #0x0, r0
    bt .L_0602B63C
    cmp/eq #0x1, r0
    bt .L_0602B648
    cmp/eq #0x2, r0
    bt .L_0602B654
    cmp/eq #0x3, r0
    bt .L_0602B660
    cmp/eq #0x4, r0
    bt .L_0602B6E4
    bra .L_0602B6EE
    nop
.L_0602B63C:
    mov.l .L_pool_0602B6A4, r4
    mov.l .L_pool_0602B6A8, r13
    mov.l .L_pool_0602B6AC, r3
    mov.l .L_pool_0602B6B0, r12
    bra .L_0602B6EE
    mov.l @r3, r6
.L_0602B648:
    mov.l .L_pool_0602B6B4, r4
    mov.l .L_pool_0602B6B8, r13
    mov.l .L_pool_0602B6BC, r3
    mov.l .L_pool_0602B6C0, r12
    bra .L_0602B6EE
    mov.l @r3, r6
.L_0602B654:
    mov.l .L_pool_0602B6C4, r4
    mov.l .L_pool_0602B6C8, r13
    mov.l .L_pool_0602B6CC, r3
    mov.l .L_pool_0602B6D0, r12
    bra .L_0602B6EE
    mov.l @r3, r6
.L_0602B660:
    mov.l .L_pool_0602B6D4, r4
    mov.l .L_pool_0602B6D8, r13
    mov.l .L_pool_0602B6DC, r3
    mov.l .L_pool_0602B6E0, r12
    bra .L_0602B6EE
    mov.l @r3, r6
    .balign 4
.L_picture_step_0602B66C:
    .4byte picture_step
.L_picture_wait_ticks_0602B670:
    .4byte picture_wait_ticks
.L_pool_0602B674:
    .4byte main_play_sound
.L_pool_0602B678:
    .4byte main_load_file
.L_pool_0602B67C:
    .4byte START_PICTURE
.L_pool_0602B680:
    .4byte SHARED_COURSE
.L_start0_bin_name_0602B684:
    .4byte start0_bin_name
.L_start1_bin_name_0602B688:
    .4byte start1_bin_name
.L_start2_bin_name_0602B68C:
    .4byte start2_bin_name
.L_start3_bin_name_0602B690:
    .4byte start3_bin_name
.L_start4_bin_name_0602B694:
    .4byte start4_bin_name
.L_pool_0602B698:
    .4byte 0x00008001
.L_pool_0602B69C:
    .4byte VDP2_TVMD
.L_pool_0602B6A0:
    .4byte VDP2_BGON
.L_pool_0602B6A4:
    .4byte START_PICTURE
.L_pool_0602B6A8:
    .4byte START0_MAP
.L_pool_0602B6AC:
    .4byte START0_SIZE
.L_pool_0602B6B0:
    .4byte START0_COLOURS
.L_pool_0602B6B4:
    .4byte START_PICTURE
.L_pool_0602B6B8:
    .4byte START1_MAP
.L_pool_0602B6BC:
    .4byte START1_SIZE
.L_pool_0602B6C0:
    .4byte START1_COLOURS
.L_pool_0602B6C4:
    .4byte START_PICTURE
.L_pool_0602B6C8:
    .4byte START2_MAP
.L_pool_0602B6CC:
    .4byte START2_SIZE
.L_pool_0602B6D0:
    .4byte START2_COLOURS
.L_pool_0602B6D4:
    .4byte START_PICTURE
.L_pool_0602B6D8:
    .4byte START3_MAP
.L_pool_0602B6DC:
    .4byte START3_SIZE
.L_pool_0602B6E0:
    .4byte START3_COLOURS
.L_0602B6E4:
    mov.l .L_pool_0602B764, r4
    mov.l .L_pool_0602B768, r13
    mov.l .L_pool_0602B76C, r3
    mov.l @r3, r6
    mov.l .L_pool_0602B770, r12
.L_0602B6EE:
    mov.l .L_pool_0602B774, r5
    mov.l .L_copy_bytes_0602B778, r3
    jsr @r3
    mov.w r14, @r10
    mov #0x1C, r1
    mov.w .L_wpool_0602B75E, r2
    mov r14, r6
    mov.l .L_pool_0602B774, r3
    mov r14, r5
    mov.l r2, @-r15
    mov.l r3, @-r15
    mov.l r1, @-r15
    mov #0x2C, r3
    mov.l .L_pool_0602B77C, r2
    mov r3, r7
    mov.l r3, @-r15
    mov.l r14, @-r15
    mov.l r14, @-r15
    mov.l r2, @-r15
    mov.l .L_put_map_box_256_0602B780, r3
    jsr @r3
    mov r13, r4
    add #0x1C, r15
    mov.w .L_wpool_0602B760, r6
    mov.w .L_wpool_0602B75E, r5
    mov.l .L_load_colours_0602B784, r2
    jsr @r2
    mov r12, r4
    mov.l .L_start_fade_in_0602B788, r3
    jsr @r3
    mov.b r8, @r11
    bra .L_0602B74A
    nop
.L_0602B730:
    mov.w @r10, r3
    add #0x1, r3
    mov.w r3, @r10
    mov.w @r10, r0
    extu.w r0, r0
    cmp/eq #0x55, r0
    bf .L_0602B74A
    mov #0x2, r2
    bra .L_0602B74A
    mov.b r2, @r11
.L_0602B744:
    mov.l .L_pool_0602B78C, r2
    jsr @r2
    mov r8, r9
.L_0602B74A:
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
.L_wpool_0602B75E:
    .2byte 0x0200
.L_wpool_0602B760:
    .2byte 0x0100
    .2byte 0xFFFF
    .balign 4
.L_pool_0602B764:
    .4byte START_PICTURE
.L_pool_0602B768:
    .4byte START4_MAP
.L_pool_0602B76C:
    .4byte START4_SIZE
.L_pool_0602B770:
    .4byte START4_COLOURS
.L_pool_0602B774:
    .4byte CHARS_BACK
.L_copy_bytes_0602B778:
    .4byte copy_bytes
.L_pool_0602B77C:
    .4byte MAP_NBG0
.L_put_map_box_256_0602B780:
    .4byte put_map_box_256
.L_load_colours_0602B784:
    .4byte load_colours
.L_start_fade_in_0602B788:
    .4byte start_fade_in
.L_pool_0602B78C:
    .4byte main_clear_vblank_routines
