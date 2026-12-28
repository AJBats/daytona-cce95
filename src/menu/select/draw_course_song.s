    /* == Ultimate: course_song == */
/* draw_course_song: the name of the course's song under the list of courses, between L and R. Its
 * pictures follow the cars' in PICS95.BIN (tools/song_pictures.py); without them it draws nothing. */
    .global draw_course_song
draw_course_song:
    mov.l r14, @-r15
    mov.l r8, @-r15
    sts.l pr, @-r15
    mov.l .L_pics95_draw, r1
    mov.l @r1, r2
    mov.l .L_pics_tag_draw, r3
    cmp/eq r3, r2
    bf .L_none_draw
    mov.l @(48, r1), r14  /* the cars' end tag; ours come after it */
    mov.l @(4, r14), r2
    mov.l .L_song_tag_draw, r3
    cmp/eq r3, r2
    bf .L_none_draw
    add #0x8, r14
    mov #0x10, r3
    mov.l .L_map_nbg2_draw, r1
    mov.l r3, @-r15
    mov.l r1, @-r15
    mov #0x2F, r4
    mov #0x32, r5
    mov #0x57, r6
    mov.l .L_clear_box_draw, r2
    jsr @r2
    mov #0x34, r7
    add #0x8, r15
    mov #0xD, r4
    mov.w .L_dim_draw, r6
    mov.w .L_chars_l_draw, r7
    bsr draw_song_picture
    mov #0x2F, r5
    mov #0xE, r4
    mov.w .L_dim_draw, r6
    mov.w .L_chars_r_draw, r7
    bsr draw_song_picture
    mov #0x52, r5
    mov.l .L_shared_course_draw, r1
    mov.b @r1, r0
    mov.l .L_shared_songs_draw, r1
    mov.b @(r0, r1), r4
    extu.b r4, r4
    mov #0xC, r0
    cmp/hi r0, r4
    bt .L_none_draw
    mov r4, r0
    shll2 r0
    shll r0
    add r14, r0
    mov.w @(10, r0), r0  /* the name's width: it goes in the middle of the 31 columns between the marks */
    mov #0x1F, r5
    sub r0, r5
    shlr r5
    mov.w .L_name_palette_draw, r6
    mov.w .L_chars_name_draw, r7
    bsr draw_song_picture
    add #0x32, r5
.L_none_draw:
    lds.l @r15+, pr
    mov.l @r15+, r8
    rts
    mov.l @r15+, r14

/* Entry r4 of the pictures r14 at column r5 in palette r6, its characters put at r7 in VRAM. */
draw_song_picture:
    mov.l r13, @-r15
    mov.l r12, @-r15
    mov.l r11, @-r15
    sts.l pr, @-r15
    mov r4, r8
    shll2 r8
    shll r8
    add r14, r8
    add #0x4, r8
    mov r5, r13
    mov r6, r12
    mov.l .L_vram_draw, r11
    add r7, r11
    mov.l @r8, r4
    mov r11, r5
    mov.w @(4, r8), r0
    mov.l .L_copy_bytes_draw, r2
    jsr @r2
    mov r0, r6
    mov.l r12, @-r15
    mov.l r11, @-r15
    mov #0x3, r0
    mov.l r0, @-r15
    mov.w @(6, r8), r0
    mov.l r0, @-r15
    mov.l @r14, r4
    mov.l .L_map_nbg2_draw, r5
    mov r13, r6
    mov.l .L_draw_picture_draw, r2
    jsr @r2
    mov #0x32, r7
    add #0x10, r15
    lds.l @r15+, pr
    mov.l @r15+, r11
    mov.l @r15+, r12
    rts
    mov.l @r15+, r13
.L_dim_draw:
    .2byte 0x0090
.L_name_palette_draw:
    .2byte 0x00B0
.L_chars_l_draw:
    .2byte 0x5000
.L_chars_r_draw:
    .2byte 0x5200
.L_chars_name_draw:
    .2byte 0x5400
    .balign 4
.L_pics95_draw:
    .4byte PICS95
.L_pics_tag_draw:
    .ascii "PICS"
.L_song_tag_draw:
    .ascii "SONG"
.L_vram_draw:
    .4byte CHARS_TEXT
.L_map_nbg2_draw:
    .4byte MAP_NBG2
.L_clear_box_draw:
    .4byte clear_box
.L_copy_bytes_draw:
    .4byte copy_bytes
.L_draw_picture_draw:
    .4byte draw_picture
.L_shared_course_draw:
    .4byte SHARED_COURSE
.L_shared_songs_draw:
    .4byte SHARED_SONGS
