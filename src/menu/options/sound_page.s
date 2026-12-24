/* sound_page: CCE's 0603176C-06031A9F
 * The sound page: rows 0A-13: output, a value for 06007C90 (guess: the music's volume), a song for
 * each course, the sound test, exit. */
    .global sound_page
sound_page:
    mov.l r14, @-r15
    mov.l r13, @-r15
    mov.l r12, @-r15
    mov.l r11, @-r15
    mov.l r10, @-r15
    mov.l r9, @-r15
    mov.l r8, @-r15
    mov #0xA, r8
    mov.l .L_pool_0603185C, r9
    sts.l pr, @-r15
    mov.l .L_pool_06031858, r6
    mov.w @(4, r6), r0
    mov.l .L_save_output_setting_06031860, r10
    extu.w r0, r5
    mov.l .L_DAT_06053955_06031864, r13
    mov.l .L_sound_cursor_06031868, r14
    mov.l .L_DAT_06042554_0603186C, r3
    mov.b @r3, r0
    extu.b r0, r0
    cmp/eq #0x0, r0
    bt/s .L_060317A0
    mov #0x0, r12
    cmp/eq #0x5, r0
    bt .L_0603182E
    bra .L_06031A76
    nop
.L_060317A0:
    mov.l .L_clear_layers_06031870, r2
    jsr @r2
    nop
    mov #0x2, r2
    mov.l .L_DAT_060536A3_06031874, r1
    mov #0x1, r0
    mov.l .L_pool_06031894, r5
    mov.b r8, @r14
    mov.b @r9, r3
    mov.b r3, @r13
    mov.b r2, @r1
    mov.l .L_DAT_060536A4_06031878, r3
    mov.l .L_DAT_060536A8_06031884, r1
    mov.b r2, @r3
    mov.l .L_DAT_060536A5_0603187C, r3
    mov.b r0, @r3
    mov.l .L_DAT_060536A6_06031880, r2
    mov.b r12, @r2
    mov.b r12, @r1
    mov.l .L_DAT_060536A7_06031888, r3
    mov.l .L_copy_bytes_0603188C, r13
    mov.b r12, @r3
    mov.l .L_pool_06031890, r2
    mov.l .L_pool_06031898, r4
    jsr @r13
    mov.l @r2, r6
    mov.l .L_pool_0603189C, r3
    mov.l .L_pool_060318A0, r5
    mov.l .L_pool_060318A4, r4
    jsr @r13
    mov.l @r3, r6
    mov.l .L_pool_060318A8, r2
    mov.l .L_pool_060318AC, r5
    mov.l .L_pool_060318B0, r4
    jsr @r13
    mov.l @r2, r6
    mov.w .L_wpool_06031852, r3
    mov #0x5, r1
    mov.l .L_pool_060318B4, r5
    mov #0x6, r7
    mov.l .L_pool_060318B8, r4
    mov.l r3, @-r15
    mov.l .L_pool_060318AC, r2
    mov #0xF, r3
    mov.l r2, @-r15
    mov.l r1, @-r15
    mov.l r3, @-r15
    mov.l .L_draw_picture_060318BC, r2
    jsr @r2
    mov #0x42, r6
    mov.l .L_DAT_06042554_0603186C, r2
    add #0x10, r15
    mov #0x5, r3
    mov.b r3, @r2
    bsr light_sound_rows
    mov.b @r14, r4
    jsr @r10
    nop
    lds.l @r15+, pr
    mov #0x1, r6
    mov.l .L_pool_060318C0, r2
    mov #0x0, r5
    mov.l @r15+, r8
    mov r5, r4
    mov.l @r15+, r9
    mov.l @r15+, r10
    mov.l @r15+, r11
    mov.l @r15+, r12
    mov.l @r15+, r13
    jmp @r2
    mov.l @r15+, r14
    /* == Ultimate: attract_menu == */
.L_0603182E:
    mov.l .L_pool_06031834, r0  /* was the input's first steps, done there */
    jmp @r0
    nop
    .balign 4
.L_pool_06031834:
    .4byte 0x002AD46C
    mov.b @r14, r1
    add #-0x1, r1
    mov.b r1, @r14
    mov.b @r14, r2
    cmp/ge r8, r2
    bt sound_page_moved
    mov.b r4, @r14
    /* The Sound page's input after the cursor has moved. tools/options_sound.py's code comes back
     * here. */
    .global sound_page_moved
sound_page_moved:
    mov.b @r14, r0
    add #-0xA, r0
    mov.b @(r0, r11), r3
    mov.b r3, @r13
    bra sound_page_redraw
    nop
.L_wpool_06031852:
    .2byte 0x00C0
    .byte 0x10, 0x00, 0xFF, 0xFF
    .balign 4
.L_pool_06031858:
    .4byte main_pads
.L_pool_0603185C:
    .4byte 0x002FC3A0
.L_save_output_setting_06031860:
    .4byte save_output_setting
.L_DAT_06053955_06031864:
    .4byte DAT_06053955
.L_sound_cursor_06031868:
    .4byte sound_cursor
.L_DAT_06042554_0603186C:
    .4byte DAT_06042554
.L_clear_layers_06031870:
    .4byte clear_layers
.L_DAT_060536A3_06031874:
    .4byte DAT_060536A3
.L_DAT_060536A4_06031878:
    .4byte DAT_060536A4
.L_DAT_060536A5_0603187C:
    .4byte DAT_060536A5
.L_DAT_060536A6_06031880:
    .4byte DAT_060536A6
.L_DAT_060536A8_06031884:
    .4byte DAT_060536A8
.L_DAT_060536A7_06031888:
    .4byte DAT_060536A7
.L_copy_bytes_0603188C:
    .4byte copy_bytes
.L_pool_06031890:
    .4byte 0x0028A7A0
.L_pool_06031894:
    .4byte 0x25E01000
.L_pool_06031898:
    .4byte 0x00283420
.L_pool_0603189C:
    .4byte 0x002819DC
.L_pool_060318A0:
    .4byte 0x25E0A000
.L_pool_060318A4:
    .4byte 0x0026C8FA
.L_pool_060318A8:
    .4byte 0x00299AC8
.L_pool_060318AC:
    .4byte 0x25E00000
.L_pool_060318B0:
    .4byte 0x00299208
.L_pool_060318B4:
    .4byte 0x25E68000
.L_pool_060318B8:
    .4byte 0x00299ACC
.L_draw_picture_060318BC:
    .4byte draw_picture
.L_pool_060318C0:
    .4byte main_stop_sound
    .4byte DAT_060539A4
    mov.w .L_wpool_0603198A, r2
    tst r5, r2
    bt sound_page_buttons
    mov.b @r14, r1
    add #0x1, r1
    mov.b r1, @r14
    mov.b @r14, r2
    cmp/gt r4, r2
    bf .L_060318DC
    mov.b r8, @r14
.L_060318DC:
    mov.b @r14, r0
    add #-0xA, r0
    mov.b @(r0, r11), r3
    mov.b r3, @r13
    /* The Sound page's input, on to drawing the page again. tools/options_sound.py's code comes back
     * here. */
    .global sound_page_redraw
sound_page_redraw:
    mov.b @r14, r4
    lds.l @r15+, pr
    mov.l @r15+, r8
    mov.l @r15+, r9
    mov.l @r15+, r10
    mov.l @r15+, r11
    mov.l @r15+, r12
    mov.l @r15+, r13
    bra light_sound_rows
    mov.l @r15+, r14
    /* The Sound page's input when neither up nor down is pressed. tools/options_sound.py's code
     * comes back here. */
    .global sound_page_buttons
sound_page_buttons:
    mov.w @(2, r6), r0
    extu.w r0, r7
    mov.w .L_wpool_0603198C, r2
    tst r7, r2
    bf/s .L_0603190A
    mov.b @r13, r4
    mov.w .L_wpool_0603198E, r1
    tst r7, r1
    bt .L_06031966
.L_0603190A:
    mov.b @r14, r0
    cmp/eq #0x13, r0
    bf .L_06031924
    lds.l @r15+, pr
    mov.l @r15+, r8
    mov.l .L_leave_sound_page_06031994, r2
    mov.l @r15+, r9
    mov.l @r15+, r10
    mov.l @r15+, r11
    mov.l @r15+, r12
    mov.l @r15+, r13
    jmp @r2
    mov.l @r15+, r14
.L_06031924:
    mov.b @r14, r0
    cmp/eq #0x12, r0
    bf .L_0603193C
    lds.l @r15+, pr
    mov.l @r15+, r8
    mov.l @r15+, r9
    mov.l @r15+, r10
    mov.l @r15+, r11
    mov.l @r15+, r12
    mov.l @r15+, r13
    bra play_sound_test
    mov.l @r15+, r14
.L_0603193C:
    mov.b @r14, r5
    mov #0xC, r2
    cmp/ge r2, r5
    bt .L_06031948
    bra .L_06031A76
    nop
.L_06031948:
    mov #0x11, r1
    cmp/gt r1, r5
    bf .L_06031952
    bra .L_06031A76
    nop
.L_06031952:
    lds.l @r15+, pr
    mov.l .L_play_course_song_06031998, r2
    mov.l @r15+, r8
    mov.l @r15+, r9
    mov.l @r15+, r10
    mov.l @r15+, r11
    mov.l @r15+, r12
    mov.l @r15+, r13
    jmp @r2
    mov.l @r15+, r14
.L_06031966:
    mov.w @(2, r6), r0
    mov.w .L_wpool_06031990, r3
    extu.w r0, r4
    tst r4, r3
    bf .L_06031976
    mov.w .L_wpool_06031992, r2
    tst r4, r2
    bt .L_0603199C
.L_06031976:
    lds.l @r15+, pr
    mov.l .L_leave_sound_page_06031994, r3
    mov.l @r15+, r8
    mov.l @r15+, r9
    mov.l @r15+, r10
    mov.l @r15+, r11
    mov.l @r15+, r12
    mov.l @r15+, r13
    jmp @r3
    mov.l @r15+, r14
.L_wpool_0603198A:
    .2byte 0x2000
.L_wpool_0603198C:
    .2byte 0x0400
.L_wpool_0603198E:
    .2byte 0x0200
.L_wpool_06031990:
    .2byte 0x0100
.L_wpool_06031992:
    .2byte 0x0800
    .balign 4
.L_leave_sound_page_06031994:
    .4byte leave_sound_page
.L_play_course_song_06031998:
    .4byte play_course_song
.L_0603199C:
    mov.l .L_pool_06031A8C, r8
    mov.w .L_wpool_06031A88, r3
    tst r5, r3
    bt .L_06031A04
    mov.b @r13, r2
    add #-0x1, r2
    mov.b r2, @r13
    mov.b @r14, r0
    cmp/eq #0x12, r0
    bf .L_060319C2
    mov.l .L_is_skipped_test_06031A90, r2
    jsr @r2
    mov.b @r13, r4
    exts.b r0, r0
    tst r0, r0
    bt .L_060319C2
    mov.b @r13, r3
    add #-0x1, r3
    mov.b r3, @r13
.L_060319C2:
    mov.b @r13, r2
    cmp/pz r2
    bt sound_page_stored
    mov.b @r14, r2
    add #-0xA, r2
    mov.l .L_DAT_06042562_06031A94, r0
    mov.b @(r0, r2), r3
    mov.b r3, @r13
    /* The Sound page's input after a row's choice is stored. tools/options_sound.py's code comes
     * back here. */
    .global sound_page_stored
sound_page_stored:
    mov.b @r14, r0
    mov.b @r13, r3
    add #-0xA, r0
    mov.b r3, @(r0, r11)
    bsr light_sound_rows
    mov.b @r14, r4
    mov.b @r14, r0
    cmp/eq #0xA, r0
    bt .L_06031A4C
    mov.b @r14, r0
    cmp/eq #0xB, r0
    bf .L_06031A76
    mov.b @r13, r2
    mov.l .L_pool_06031A98, r3
    mov.b r2, @r8
    mov.b @r8, r4
    lds.l @r15+, pr
    mov.l @r15+, r8
    mov.l @r15+, r9
    mov.l @r15+, r10
    mov.l @r15+, r11
    mov.l @r15+, r12
    mov.l @r15+, r13
    jmp @r3
    mov.l @r15+, r14
.L_06031A04:
    mov.l .L_pool_06031A9C, r3
    tst r3, r5
    bt .L_06031A76
    mov.b @r13, r2
    add #0x1, r2
    mov.b r2, @r13
    mov.b @r14, r0
    cmp/eq #0x12, r0
    bf .L_06031A28
    mov.l .L_is_skipped_test_06031A90, r1
    jsr @r1
    mov.b @r13, r4
    exts.b r0, r0
    tst r0, r0
    bt .L_06031A28
    mov.b @r13, r3
    add #0x1, r3
    mov.b r3, @r13
.L_06031A28:
    mov.b @r13, r2
    mov.b @r14, r3
    mov.l .L_DAT_06042562_06031A94, r0
    add #-0xA, r3
    mov.b @(r0, r3), r1
    extu.b r1, r1
    cmp/gt r1, r2
    bf .L_06031A3A
    mov.b r12, @r13
.L_06031A3A:
    mov.b @r14, r0
    mov.b @r13, r3
    add #-0xA, r0
    mov.b r3, @(r0, r11)
    bsr light_sound_rows
    mov.b @r14, r4
    mov.b @r14, r0
    cmp/eq #0xA, r0
    bf .L_06031A56
.L_06031A4C:
    mov.b @r13, r2
    jsr @r10
    mov.b r2, @r9
    bra .L_06031A76
    nop
.L_06031A56:
    mov.b @r14, r0
    cmp/eq #0xB, r0
    bf .L_06031A76
    mov.b @r13, r2
    mov.b r2, @r8
    mov.b @r8, r4
    lds.l @r15+, pr
    mov.l .L_pool_06031A98, r3
    mov.l @r15+, r8
    mov.l @r15+, r9
    mov.l @r15+, r10
    mov.l @r15+, r11
    mov.l @r15+, r12
    mov.l @r15+, r13
    jmp @r3
    mov.l @r15+, r14
.L_06031A76:
    lds.l @r15+, pr
    mov.l @r15+, r8
    mov.l @r15+, r9
    mov.l @r15+, r10
    mov.l @r15+, r11
    mov.l @r15+, r12
    mov.l @r15+, r13
    rts
    mov.l @r15+, r14
.L_wpool_06031A88:
    .2byte 0x4000
    .2byte 0xFFFF
    .balign 4
.L_pool_06031A8C:
    .4byte 0x002FC3A1
.L_is_skipped_test_06031A90:
    .4byte is_skipped_test
.L_DAT_06042562_06031A94:
    .4byte DAT_06042562
.L_pool_06031A98:
    .4byte main_set_cd_volume
.L_pool_06031A9C:
    .4byte 0x00008000
