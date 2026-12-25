/* controller_page: CCE's 06031AE8-06031DE9
 * The controller page: up and down pick one of five button layouts (002FD72B) for each pad by its
 * type; redraws when a pad is changed. */

/* Ultimate, steering_menu:
 * Options > KEY CONFIG: STEERING : AUTO / WHEEL / STICK (patches/steering_choice.s) and EDIT in
 * TYPE E's place (patches/edit_keys.s).
 *
 * The page's code (SLCT.BIN 06031AE8) jumps to tools/options_keys.py's,
 * which OPT.DAT carries to 002B1000 while Options is up:
 * - 06032378, the draw of a player's TYPE boxes, ends there instead of its
 * epilogue, to draw the player's STEERING row and EDIT box as well, and
 * the labels for EDIT (on the page's first draw, when a controller changes
 * and when the type steps);
 * - the page's input calls there before its loop over the players, for left
 * and right and for editing. The call takes the loop's first two steps' place: their
 * literal (002FD72B) points at the routine instead, which sets what they
 * set, and the loop's own first step runs in the call's delay slot.
 */

    .global controller_page
controller_page:
    mov.l r14, @-r15
    mov.l r13, @-r15
    mov.l r12, @-r15
    mov.l r11, @-r15
    mov.l r10, @-r15
    mov.l r9, @-r15
    mov.l r8, @-r15
    sts.l pr, @-r15
    mov.l .L_pool_06031B4C, r5
    add #-0x10, r15
    mov r15, r4
    add #0x8, r4
    mov r15, r6
    add #0x10, r6
    cmp/hs r6, r4
    bt .L_06031B20
.L_06031B08:
    mov.w @(4, r5), r0
    add #0xC, r5
    extu.w r0, r0
    mov.l r0, @r4
    mov.w @(4, r5), r0
    add #0x4, r4
    extu.w r0, r0
    mov.l r0, @r4
    add #0x4, r4
    cmp/hs r6, r4
    bf/s .L_06031B08
    add #0xC, r5
.L_06031B20:
    mov.l .L_controller_pads_06031B50, r9
    mov #0x0, r8
    mov.l .L_pool_06031B54, r13
    mov.l .L_options_page_step_06031B58, r2
    mov.b @r2, r0
    extu.b r0, r0
    cmp/eq #0x0, r0
    bt/s .L_06031B5C
    mov #0x2, r10
    cmp/eq #0x5, r0
    bt .L_06031C2C
    bra .L_06031DD6
    nop
    .2byte 0xFFFF
    .balign 4
.L_DAT_06041206_06031B3C:
    .4byte DAT_06041206
.L_option_ends_06031B40:
    .4byte option_ends
.L_DAT_060411FC_06031B44:
    .4byte DAT_060411FC
.L_sound_option_ends_06031B48:
    .4byte sound_option_ends
.L_pool_06031B4C:
    .4byte main_pads
.L_controller_pads_06031B50:
    .4byte controller_pads
.L_pool_06031B54:
    .4byte main_pad_types
.L_options_page_step_06031B58:
    .4byte options_page_step
.L_06031B5C:
    mov.l .L_clear_layers_06031C5C, r3
    jsr @r3
    nop
    mov #0x10, r1
    mov.l .L_pool_06031C60, r3
    mov #0x38, r7
    mov.l .L_clear_box_06031C64, r2
    mov #0x3F, r6
    mov.l r1, @-r15
    mov #0x0, r5
    mov.l r3, @-r15
    jsr @r2
    mov r5, r4
    mov #0x10, r3
    mov.l .L_pool_06031C68, r2
    mov #0x38, r7
    mov.l .L_clear_box_06031C64, r1
    mov #0x3F, r6
    mov.l r3, @-r15
    mov #0x0, r5
    mov.l r2, @-r15
    jsr @r1
    mov r5, r4
    add #0x10, r15
    mov.l .L_pool_06031C6C, r2
    mov #0xF, r3
    mov.l .L_pool_06031C70, r1
    mov.w r3, @r2
    mov.l .L_pool_06031C74, r5
    mov.l .L_pool_06031C78, r4
    mov.l .L_copy_bytes_06031C7C, r3
    jsr @r3
    mov.l @r1, r6
    mov.l .L_pool_06031C80, r2
    mov.l .L_pool_06031C84, r5
    mov.l .L_pool_06031C88, r4
    mov.l .L_copy_bytes_06031C7C, r3
    jsr @r3
    mov.l @r2, r6
    mov r8, r14
.L_06031BAC:
    bsr draw_layout_numbers
    mov r14, r4
    bsr draw_controller
    mov r14, r4
    add #0x1, r14
    bsr draw_layout_numbers
    mov r14, r4
    bsr draw_controller
    mov r14, r4
    add #0x1, r14
    cmp/ge r10, r14
    bf .L_06031BAC
    mov.l .L_draw_picture_06031C8C, r12
    mov #0x5, r1
    mov.l .L_pool_06031C94, r4
    mov #0x6, r7
    mov.l .L_pool_06031C90, r14
    mov #0x37, r6
    mov.w .L_wpool_06031C56, r3
    mov.l r3, @-r15
    mov.l .L_pool_06031C84, r2
    mov #0x1A, r3
    mov.l r2, @-r15
    mov.l r1, @-r15
    mov.l r3, @-r15
    jsr @r12
    mov r14, r5
    mov #0x3, r1
    mov.l .L_pool_06031C98, r4
    mov #0xC, r7
    mov.w .L_wpool_06031C58, r2
    mov #0x14, r6
    mov.l .L_pool_06031C84, r3
    mov.l r2, @-r15
    mov.l r3, @-r15
    mov #0xA, r3
    mov.l r1, @-r15
    mov.l r3, @-r15
    jsr @r12
    mov r14, r5
    mov.w .L_wpool_06031C58, r2
    mov #0x3, r1
    mov.l .L_pool_06031C9C, r4
    mov #0x21, r7
    mov.l .L_pool_06031C84, r3
    mov #0x14, r6
    mov.l r2, @-r15
    mov.l r3, @-r15
    mov.l r1, @-r15
    mov #0xA, r3
    mov.l r3, @-r15
    jsr @r12
    mov r14, r5
    add #0x30, r15
    mov.l .L_controller_page_unused_06031CA0, r3
    mov.b @r13, r2
    mov.l .L_options_page_step_06031CA4, r1
    mov.b r2, @r9
    mov.b @(1, r13), r0
    mov #0x5, r2
    mov.b r0, @(1, r9)
    mov.b r8, @r3
    bra .L_06031DD6
    mov.b r2, @r1
.L_06031C2C:
    mov.l .L_pool_06031CA8, r12
    /* == Ultimate: steering_menu == */
    jsr @r12  /* was mov r8,r14 */
.L_06031C30:
    mov r9, r0
    mov.b @(r0, r14), r3
    extu.b r3, r3
    mov r13, r0
    mov.b @(r0, r14), r2
    extu.b r2, r2
    cmp/eq r2, r3
    bt .L_06031CAC
    bsr draw_layout_numbers
    mov r14, r4
    bsr draw_controller
    mov r14, r4
    mov r14, r2
    add r9, r2
    mov r13, r0
    mov.b @(r0, r14), r3
    mov.b r3, @r2
    bra .L_06031D82
    nop
.L_wpool_06031C56:
    .2byte 0x00C0
.L_wpool_06031C58:
    .2byte 0x0090
    .2byte 0xFFFF
    .balign 4
.L_clear_layers_06031C5C:
    .4byte clear_layers
.L_pool_06031C60:
    .4byte MAP_NBG1
.L_clear_box_06031C64:
    .4byte clear_box
.L_pool_06031C68:
    .4byte MAP_NBG1_RIGHT
.L_pool_06031C6C:
    .4byte VDP2_BGON
.L_pool_06031C70:
    .4byte OPT_KEYS_SIZE
.L_pool_06031C74:
    .4byte CHARS_TEXT
.L_pool_06031C78:
    .4byte OPT_KEYS_CHARS
.L_copy_bytes_06031C7C:
    .4byte copy_bytes
.L_pool_06031C80:
    .4byte OPT_TYPES_SIZE
.L_pool_06031C84:
    .4byte CHARS_OPTIONS
.L_pool_06031C88:
    .4byte OPT_TYPES_CHARS
.L_draw_picture_06031C8C:
    .4byte draw_picture
.L_pool_06031C90:
    .4byte MAP_NBG2
.L_pool_06031C94:
    .4byte OPT_KEY_CONFIG_MAP
.L_pool_06031C98:
    .4byte OPT_PLAYER_1_MAP
.L_pool_06031C9C:
    .4byte OPT_PLAYER_2_MAP
.L_controller_page_unused_06031CA0:
    .4byte controller_page_unused
.L_options_page_step_06031CA4:
    .4byte options_page_step
    /* == Ultimate: steering_menu == */
.L_pool_06031CA8:
    .4byte OPT_OUR_KEYS_CODE_2  /* kc_sides, was 002FD72B (for mov.l at 06031C2C) */
.L_06031CAC:
    mov r14, r4
    shll2 r4
    mov r15, r3
    add #0x8, r3
    add r3, r4
    mov r14, r11
    mov.l @r4, r1
    mov r14, r2
    shll r11
    add r2, r11
    mov.w .L_wpool_06031D1E, r2
    tst r2, r1
    bt/s .L_06031D28
    exts.b r11, r11
    mov.l .L_pool_06031D20, r1
    mov #0x1, r6
    mov r6, r5
    jsr @r1
    mov #0x0, r4
    mov r11, r0
    mov.l .L_pad_layout_group_06031D24, r3
    mov r14, r4
    add r12, r0
    add r13, r4
    mov.l r0, @r15
    mov.l r0, @-r15
    mov.l r4, @(8, r15)
    jsr @r3
    mov.b @r4, r4
    extu.b r0, r0
    mov.l @r15+, r2
    add r2, r0
    mov.b @r0, r3
    add #-0x1, r3
    mov.b r3, @r0
    mov.l @(4, r15), r4
    mov.l .L_pad_layout_group_06031D24, r3
    jsr @r3
    mov.b @r4, r4
    extu.b r0, r0
    mov.l @r15, r2
    add r2, r0
    mov.b @r0, r3
    cmp/pz r3
    bt .L_06031D16
    add r12, r11
    mov.l .L_pad_layout_group_06031D24, r3
    mov r13, r0
    jsr @r3
    mov.b @(r0, r14), r4
    extu.b r0, r0
    mov #0x4, r2
    mov.b r2, @(r0, r11)
.L_06031D16:
    bsr draw_layout_numbers
    mov r14, r4
    bra .L_06031D82
    nop
.L_wpool_06031D1E:
    .2byte 0x1000
    .balign 4
.L_pool_06031D20:
    .4byte main_play_sound
.L_pad_layout_group_06031D24:
    .4byte pad_layout_group
.L_06031D28:
    mov.w .L_wpool_06031E12, r1
    mov.l @r4, r0
    tst r1, r0
    bt .L_06031D82
    mov.l .L_pool_06031E1C, r3
    mov #0x1, r6
    mov r6, r5
    jsr @r3
    mov #0x0, r4
    mov r11, r0
    mov.l .L_pad_layout_group_06031E20, r3
    mov r14, r4
    add r12, r0
    add r13, r4
    mov.l r0, @r15
    mov.l r0, @-r15
    mov.l r4, @(8, r15)
    jsr @r3
    mov.b @r4, r4
    extu.b r0, r0
    mov.l @r15+, r2
    add r2, r0
    mov.b @r0, r3
    add #0x1, r3
    mov.b r3, @r0
    mov.l @(4, r15), r4
    mov.l .L_pad_layout_group_06031E20, r3
    jsr @r3
    mov.b @r4, r4
    extu.b r0, r0
    mov.l @r15, r2
    mov #0x5, r1
    add r2, r0
    mov.b @r0, r3
    cmp/ge r1, r3
    bf .L_06031D7E
    mov.l .L_pad_layout_group_06031E20, r3
    add r12, r11
    mov r13, r0
    jsr @r3
    mov.b @(r0, r14), r4
    extu.b r0, r0
    mov.b r8, @(r0, r11)
.L_06031D7E:
    bsr draw_layout_numbers
    mov r14, r4
.L_06031D82:
    add #0x1, r14
    cmp/ge r10, r14
    bt .L_06031D8C
    bra .L_06031C30
    nop
.L_06031D8C:
    mov.l .L_pool_06031E24, r4
    mov.w @(2, r4), r0
    mov.w .L_wpool_06031E14, r3
    extu.w r0, r4
    tst r4, r3
    bf .L_06031DAA
    mov.w .L_wpool_06031E16, r2
    tst r4, r2
    bf .L_06031DAA
    mov.w .L_wpool_06031E18, r3
    tst r4, r3
    bf .L_06031DAA
    mov.w .L_wpool_06031E1A, r2
    tst r4, r2
    bt .L_06031DD6
.L_06031DAA:
    mov #0x0, r6
    mov.l .L_pool_06031E1C, r3
    mov #0x1, r5
    jsr @r3
    mov r6, r4
    mov.l .L_select_state_06031E28, r3
    mov #0xD, r1
    mov.l .L_pool_06031E2C, r0
    mov #0x5, r2
    mov.b r2, @r3
    mov.l .L_clear_layers_06031E30, r2
    jsr @r2
    mov.w r1, @r0
    mov.l .L_pool_06031E34, r3
    mov.l .L_pool_06031E38, r5
    mov.l .L_pool_06031E3C, r4
    mov.l .L_copy_bytes_06031E40, r2
    jsr @r2
    mov.l @r3, r6
    mov.l .L_light_option_rows_06031E44, r3
    jsr @r3
    nop
.L_06031DD6:
    add #0x10, r15
    lds.l @r15+, pr
    mov.l @r15+, r8
    mov.l @r15+, r9
    mov.l @r15+, r10
    mov.l @r15+, r11
    mov.l @r15+, r12
    mov.l @r15+, r13
    rts
    mov.l @r15+, r14
