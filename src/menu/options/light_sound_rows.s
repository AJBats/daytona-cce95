/* light_sound_rows: CCE's 060312D0-0603176B
 * light_option_rows for the sound page (0603FB20). */

/* Ultimate, attract_menu:
 * Options > Sound > ATTRACT : ORIGINAL / CCE (docs/attract.md).
 *
 * The Sound page (SLCT.BIN) keeps the cursor's row in 06053954, 10 for
 * SOUND MODE to 19 for EXIT; 060312D0 draws the page's text for a row and
 * 0603182E takes the page's input. Both jump to tools/options_sound.py's
 * code, which OPT.DAT carries to 0x2AD468 while Options is up: ATTRACT is
 * row 20, between S.E. TEST and EXIT, which goes a row down to make room.
 */

    .global light_sound_rows
    /* == Ultimate: attract_menu == */
light_sound_rows:
    mov.l .L_pool_060312D8, r0  /* was the draw's first steps, done there */
    jmp @r0
    nop
    .2byte 0x0009
    .balign 4
.L_pool_060312D8:
    .4byte OPT_OUR_CODE
    /* The Sound page's draw after its first steps, which tools/options_sound.py's code has done. */
    .global sound_rows_rest
sound_rows_rest:
    mov.l .L_sound_rows_060313AC, r14
    mov r12, r7
    mov.l r11, @-r15
    add r14, r5
    mov.l r10, @-r15
    mov.l r9, @-r15
    mov.l r8, @-r15
    sts.l pr, @-r15
    add #-0xC, r15
.L_060312EE:
    mov r6, r0
    mov.w r0, @(8, r5)
    add #0x2, r7
    add #0xC, r5
    mov #0x1D, r3
    mov.w r0, @(8, r5)
    cmp/hs r3, r7
    bf/s .L_060312EE
    add #0xC, r5
    mov.w .L_wpool_060313A4, r7
    mov r12, r5
    mov.l .L_sound_option_values_060313B0, r6
    mov r7, r0
    mov.w r0, @(20, r14)
    mov r6, r9
    mov #0x38, r0
    mov r6, r8
    mov.w r7, @(r0, r14)
    add #0x1, r8
    add #0x6C, r0
    mov.w r7, @(r0, r14)
    add #0xC, r0
    mov.w r7, @(r0, r14)
    add #0x18, r0
    mov.w r7, @(r0, r14)
    add #0x18, r0
    mov.w r7, @(r0, r14)
    add #0x18, r0
    mov.w r7, @(r0, r14)
    add #0x18, r0
    mov.w r7, @(r0, r14)
    add #0x18, r0
    mov.w r7, @(r0, r14)
    add #0xC, r0
    mov.w r7, @(r0, r14)
    add #0xC, r0
    mov.w r7, @(r0, r14)
    add #0xC, r0
    mov.w r7, @(r0, r14)
    add #0xC, r0
    mov.w r7, @(r0, r14)
    mov.w .L_wpool_060313A6, r13
    exts.b r4, r10
    mov.l r10, @r15
    add #-0xA, r10
    add r6, r10
    mov.w .L_wpool_060313A8, r6
.L_0603134C:
    mov.b @r9, r3
    mov r5, r2
    extu.b r3, r3
    add #-0x2, r2
    cmp/eq r2, r3
    bf/s .L_0603136C
    mov r5, r11
    mov r5, r2
    mov r5, r3
    shll r2
    add r3, r2
    shll2 r2
    exts.w r2, r2
    add r14, r2
    mov r7, r0
    mov.w r0, @(8, r2)
.L_0603136C:
    mov.b @r8, r3
    add #-0x5, r11
    extu.b r3, r3
    cmp/eq r11, r3
    bf .L_06031388
    mov r5, r3
    mov r5, r2
    shll r3
    add r2, r3
    shll2 r3
    exts.w r3, r3
    add r14, r3
    mov r7, r0
    mov.w r0, @(8, r3)
.L_06031388:
    mov.l @r15, r0
    add #-0xA, r0
    mov #0xA, r1
    cmp/hs r1, r0
    bf .L_06031396
    bra .L_06031590
    nop
.L_06031396:
    shll r0
    mov r0, r1
    mova DAT_060313B4, r0
    mov.w @(r0, r1), r0
    braf r0
    nop
.L_base_060313A2:
    .2byte 0x0080
.L_wpool_060313A4:
    .2byte 0x0090
.L_wpool_060313A6:
    .2byte 0x00A0
.L_wpool_060313A8:
    .2byte 0x00B0
    .2byte 0xFFFF
    .balign 4
.L_sound_rows_060313AC:
    .4byte sound_rows
.L_sound_option_values_060313B0:
    .4byte sound_option_values
    .balign 4
DAT_060313B4:
    .2byte .L_060313C8 - .L_base_060313A2
    .2byte .L_06031404 - .L_base_060313A2
    .2byte .L_0603143E - .L_base_060313A2
    .2byte .L_06031474 - .L_base_060313A2
    .2byte .L_060314AA - .L_base_060313A2
    .2byte .L_060314DC - .L_base_060313A2
    .2byte .L_0603150E - .L_base_060313A2
    .2byte .L_06031540 - .L_base_060313A2
    .2byte .L_0603155C - .L_base_060313A2
    .2byte .L_06031578 - .L_base_060313A2
.L_060313C8:
    mov r5, r0
    cmp/eq #0x1, r0
    bf .L_060313E0
    mov r5, r2
    mov r5, r3
    shll r2
    add r3, r2
    shll2 r2
    exts.w r2, r2
    add r14, r2
    mov r6, r0
    mov.w r0, @(8, r2)
.L_060313E0:
    mov.b @r10, r3
    mov r5, r2
    extu.b r3, r3
    add #-0x2, r2
    cmp/eq r2, r3
    bt .L_060313F0
    bra .L_06031590
    nop
.L_060313F0:
    mov r5, r2
    mov r5, r3
    shll r2
    add r3, r2
    shll2 r2
    exts.w r2, r2
    add r14, r2
    mov r13, r0
    bra .L_06031590
    mov.w r0, @(8, r2)
.L_06031404:
    mov r5, r0
    cmp/eq #0x4, r0
    bf .L_0603141C
    mov r5, r3
    mov r5, r2
    shll r3
    add r2, r3
    shll2 r3
    exts.w r3, r3
    add r14, r3
    mov r6, r0
    mov.w r0, @(8, r3)
.L_0603141C:
    mov.b @r10, r3
    extu.b r3, r3
    cmp/eq r11, r3
    bt .L_06031428
    bra .L_06031590
    nop
.L_06031428:
    mov r5, r3
    mov r5, r2
    shll r3
    add r2, r3
    shll2 r3
    exts.w r3, r3
    add r14, r3
    mov r13, r0
    mov.w r0, @(8, r3)
    bra .L_06031590
    nop
.L_0603143E:
    mov r5, r0
    cmp/eq #0xD, r0
    bf .L_06031456
    mov r5, r3
    mov r5, r2
    shll r3
    add r2, r3
    shll2 r3
    exts.w r3, r3
    add r14, r3
    mov r6, r0
    mov.w r0, @(8, r3)
.L_06031456:
    mov r5, r0
    cmp/eq #0xE, r0
    bt .L_06031460
    bra .L_06031590
    nop
.L_06031460:
    mov r5, r2
    mov r5, r3
    shll r2
    add r3, r2
    shll2 r2
    exts.w r2, r2
    add r14, r2
    mov r6, r0
    bra .L_06031590
    mov.w r0, @(8, r2)
.L_06031474:
    mov r5, r0
    cmp/eq #0xD, r0
    bf .L_0603148C
    mov r5, r3
    mov r5, r2
    shll r3
    add r2, r3
    shll2 r3
    exts.w r3, r3
    add r14, r3
    mov r6, r0
    mov.w r0, @(8, r3)
.L_0603148C:
    mov r5, r0
    cmp/eq #0x10, r0
    bt .L_06031496
    bra .L_06031590
    nop
.L_06031496:
    mov r5, r2
    mov r5, r3
    shll r2
    add r3, r2
    shll2 r2
    exts.w r2, r2
    add r14, r2
    mov r6, r0
    bra .L_06031590
    mov.w r0, @(8, r2)
.L_060314AA:
    mov r5, r0
    cmp/eq #0xD, r0
    bf .L_060314C2
    mov r5, r3
    mov r5, r2
    shll r3
    add r2, r3
    shll2 r3
    exts.w r3, r3
    add r14, r3
    mov r6, r0
    mov.w r0, @(8, r3)
.L_060314C2:
    mov r5, r0
    cmp/eq #0x12, r0
    bf .L_06031590
    mov r5, r2
    mov r5, r3
    shll r2
    add r3, r2
    shll2 r2
    exts.w r2, r2
    add r14, r2
    mov r6, r0
    bra .L_06031590
    mov.w r0, @(8, r2)
.L_060314DC:
    mov r5, r0
    cmp/eq #0xD, r0
    bf .L_060314F4
    mov r5, r3
    mov r5, r2
    shll r3
    add r2, r3
    shll2 r3
    exts.w r3, r3
    add r14, r3
    mov r6, r0
    mov.w r0, @(8, r3)
.L_060314F4:
    mov r5, r0
    cmp/eq #0x14, r0
    bf .L_06031590
    mov r5, r2
    mov r5, r3
    shll r2
    add r3, r2
    shll2 r2
    exts.w r2, r2
    add r14, r2
    mov r6, r0
    bra .L_06031590
    mov.w r0, @(8, r2)
.L_0603150E:
    mov r5, r0
    cmp/eq #0xD, r0
    bf .L_06031526
    mov r5, r3
    mov r5, r2
    shll r3
    add r2, r3
    shll2 r3
    exts.w r3, r3
    add r14, r3
    mov r6, r0
    mov.w r0, @(8, r3)
.L_06031526:
    mov r5, r0
    cmp/eq #0x16, r0
    bf .L_06031590
    mov r5, r2
    mov r5, r3
    shll r2
    add r3, r2
    shll2 r2
    exts.w r2, r2
    add r14, r2
    mov r6, r0
    bra .L_06031590
    mov.w r0, @(8, r2)
.L_06031540:
    mov r5, r0
    cmp/eq #0x18, r0
    bf .L_06031590
    mov r5, r3
    mov r5, r2
    shll r3
    add r2, r3
    shll2 r3
    exts.w r3, r3
    add r14, r3
    mov r6, r0
    mov.w r0, @(8, r3)
    bra .L_06031590
    nop
.L_0603155C:
    mov r5, r0
    cmp/eq #0x1A, r0
    bf .L_06031590
    mov r5, r3
    mov r5, r2
    shll r3
    add r2, r3
    shll2 r3
    exts.w r3, r3
    add r14, r3
    mov r6, r0
    mov.w r0, @(8, r3)
    bra .L_06031590
    nop
.L_06031578:
    mov r5, r0
    cmp/eq #0x1C, r0
    bf .L_06031590
    mov r5, r3
    mov r5, r2
    shll r3
    add r2, r3
    shll2 r3
    exts.w r3, r3
    add r14, r3
    mov r6, r0
    mov.w r0, @(8, r3)
.L_06031590:
    add #0x1, r5
    mov #0x1D, r2
    cmp/hs r2, r5
    bt .L_0603159C
    bra .L_0603134C
    nop
.L_0603159C:
    bsr clear_song_name
    nop
    bsr set_song_names
    nop
    bsr set_test_name
    nop
    mov.l .L_sound_test_name_x_06031758, r8
    mov #0x3, r10
    mov.l .L_pool_06031760, r11
    mov r12, r13
    mov.l .L_pool_0603175C, r9
    mov.l .L_pool_06031764, r12
.L_060315B4:
    mov r13, r0
    cmp/eq #0x1B, r0
    bf .L_060315C4
    mov.l r12, @(4, r15)
    mov.b @r8, r0
    mov.b r0, @(8, r15)
    bra .L_060315CA
    nop
.L_060315C4:
    mov.l r9, @(4, r15)
    mov r10, r0
    mov.b r0, @(8, r15)
.L_060315CA:
    mov r13, r3
    mov r13, r2
    shll r3
    add r2, r3
    shll2 r3
    exts.w r3, r3
    add r14, r3
    mov.l r3, @r15
    mov.w @(8, r3), r0
    extu.w r0, r0
    mov.l r0, @-r15
    mov.l @(8, r15), r3
    mov #0x10, r0
    mov.l r3, @-r15
    mov.b @(r0, r15), r0
    extu.b r0, r0
    mov.l r0, @-r15
    mov.l @(12, r15), r3
    mov.b @(10, r3), r0
    extu.b r0, r0
    mov.l r0, @-r15
    mov.l @(16, r15), r7
    mov.w @(6, r7), r0
    mov.l @(16, r15), r6
    extu.w r0, r0
    mov r0, r7
    add #-0x4, r7
    mov.w @(4, r6), r0
    extu.w r0, r0
    mov r0, r6
    add #0x14, r6
    mov.l @(16, r15), r4
    mov r11, r5
    mov.l .L_draw_picture_06031768, r3
    jsr @r3
    mov.l @r4, r4
    add #0x1, r13
    mov r13, r0
    cmp/eq #0x1B, r0
    bf/s .L_06031626
    add #0x10, r15
    mov.l r12, @(8, r15)
    mov.b @r8, r0
    mov.b r0, @(4, r15)
    bra .L_0603162C
    nop
.L_06031626:
    mov r10, r0
    mov.l r9, @(8, r15)
    mov.b r0, @(4, r15)
.L_0603162C:
    mov r13, r3
    mov r13, r2
    shll r3
    add r2, r3
    shll2 r3
    exts.w r3, r3
    add r14, r3
    mov r11, r5
    mov.l r3, @r15
    mov.w @(8, r3), r0
    extu.w r0, r0
    mov.l r0, @-r15
    mov.l @(12, r15), r3
    mov.l r3, @-r15
    mov.b @(12, r15), r0
    extu.b r0, r0
    mov.l r0, @-r15
    mov.l @(12, r15), r3
    mov.b @(10, r3), r0
    extu.b r0, r0
    mov.l r0, @-r15
    mov.l @(16, r15), r7
    mov.l @(16, r15), r6
    mov.w @(6, r7), r0
    extu.w r0, r0
    mov r0, r7
    mov.w @(4, r6), r0
    add #-0x4, r7
    extu.w r0, r0
    mov r0, r6
    add #0x14, r6
    mov.l @(16, r15), r4
    mov.l .L_draw_picture_06031768, r3
    jsr @r3
    mov.l @r4, r4
    add #0x1, r13
    mov r13, r0
    cmp/eq #0x1B, r0
    bf/s .L_06031686
    add #0x10, r15
    mov.l r12, @(4, r15)
    mov.b @r8, r0
    mov.b r0, @(8, r15)
    bra .L_0603168C
    nop
.L_06031686:
    mov r10, r0
    mov.l r9, @(4, r15)
    mov.b r0, @(8, r15)
.L_0603168C:
    mov r13, r3
    mov r13, r2
    shll r3
    add r2, r3
    shll2 r3
    exts.w r3, r3
    add r14, r3
    mov.l r3, @r15
    mov.w @(8, r3), r0
    extu.w r0, r0
    mov.l r0, @-r15
    mov #0x10, r0
    mov.l @(8, r15), r3
    mov.l r3, @-r15
    mov.b @(r0, r15), r0
    extu.b r0, r0
    mov.l r0, @-r15
    mov.l @(12, r15), r3
    mov.b @(10, r3), r0
    extu.b r0, r0
    mov.l r0, @-r15
    mov.l @(16, r15), r7
    mov.l @(16, r15), r6
    mov.w @(6, r7), r0
    extu.w r0, r0
    mov r0, r7
    mov.w @(4, r6), r0
    add #-0x4, r7
    extu.w r0, r0
    mov r0, r6
    add #0x14, r6
    mov r11, r5
    mov.l @(16, r15), r4
    mov.l .L_draw_picture_06031768, r3
    jsr @r3
    mov.l @r4, r4
    add #0x1, r13
    mov r13, r0
    cmp/eq #0x1B, r0
    bf/s .L_060316E8
    add #0x10, r15
    mov.l r12, @(4, r15)
    mov.b @r8, r0
    mov.b r0, @(8, r15)
    bra .L_060316EE
    nop
.L_060316E8:
    mov.l r9, @(4, r15)
    mov r10, r0
    mov.b r0, @(8, r15)
.L_060316EE:
    mov r13, r3
    mov r13, r2
    shll r3
    add r2, r3
    shll2 r3
    exts.w r3, r3
    add r14, r3
    mov.l r3, @r15
    mov.w @(8, r3), r0
    extu.w r0, r0
    mov.l r0, @-r15
    mov.l @(8, r15), r3
    mov #0x10, r0
    mov.l r3, @-r15
    mov.b @(r0, r15), r0
    extu.b r0, r0
    mov.l r0, @-r15
    mov.l @(12, r15), r3
    mov.b @(10, r3), r0
    extu.b r0, r0
    mov.l r0, @-r15
    mov.l @(16, r15), r7
    mov.w @(6, r7), r0
    mov.l @(16, r15), r6
    extu.w r0, r0
    mov r0, r7
    add #-0x4, r7
    mov.w @(4, r6), r0
    extu.w r0, r0
    mov r0, r6
    add #0x14, r6
    mov.l @(16, r15), r4
    mov r11, r5
    mov.l .L_draw_picture_06031768, r3
    jsr @r3
    mov.l @r4, r4
    add #0x1, r13
    mov #0x1D, r2
    cmp/hs r2, r13
    bt/s .L_06031744
    add #0x10, r15
    bra .L_060315B4
    nop
.L_06031744:
    add #0xC, r15
    lds.l @r15+, pr
    mov.l @r15+, r8
    mov.l @r15+, r9
    mov.l @r15+, r10
    mov.l @r15+, r11
    mov.l @r15+, r12
    mov.l @r15+, r13
    rts
    mov.l @r15+, r14
    .balign 4
.L_sound_test_name_x_06031758:
    .4byte sound_test_name_x
.L_pool_0603175C:
    .4byte CHARS_OPTIONS
.L_pool_06031760:
    .4byte MAP_NBG2
.L_pool_06031764:
    .4byte CHARS_TEXT + 0x1000
.L_draw_picture_06031768:
    .4byte draw_picture
