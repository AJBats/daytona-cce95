/* cover_mode: CCE's 0602A77C-0602A7FF
 * Fills the box over item r4 on NBG3 with character 0 in palette 20; mode_fade_step blends that
 * layer, which makes the item glow. The glow is a guess. */
    .global cover_mode
cover_mode:
    mov.l r14, @-r15
    mov #0x20, r3
    mov.l .L_pool_0602A7F8, r2
    sts.l pr, @-r15
    mov.l .L_mode_pictures_0602A7F0, r1
    add #-0xC, r15
    mov.w .L_wpool_0602A7C6, r7
    mov.b r4, @r15
    mov.l r3, @-r15
    mov.l r2, @-r15
    mov.b @(8, r15), r0
    mov r0, r14
    shll2 r14
    add r1, r14
    mov.b @(1, r14), r0
    mov.b r0, @(12, r15)
    mov.b @r14, r6
    mov r0, r3
    mov.b @(3, r14), r0
    add r3, r0
    mov.l .L_clear_box_0602A7FC, r3
    add r0, r7
    mov #0x10, r0
    mov.b r6, @(r0, r15)
    mov.b @(2, r14), r0
    add r6, r0
    mov r0, r6
    mov.b @(12, r15), r0
    mov r0, r5
    mov #0x10, r0
    mov.b @(r0, r15), r4
    jsr @r3
    add #0x1, r6
    add #0x14, r15
    lds.l @r15+, pr
    rts
    mov.l @r15+, r14
.L_wpool_0602A7C6:
    .2byte 0x00FF
    .balign 4
.L_pool_0602A7C8:
    .4byte TITLED_ARCADE_MAP
.L_pool_0602A7CC:
    .4byte TITLED_TIME_ATTACK_MAP
.L_pool_0602A7D0:
    .4byte TITLED_TWO_PLAYER_MAP
.L_pool_0602A7D4:
    .4byte TITLED_LINK_MAP
.L_pool_0602A7D8:
    .4byte TITLED_RECORDS_MAP
.L_pool_0602A7DC:
    .4byte TITLED_OPTIONS_MAP
.L_pool_0602A7E0:
    .4byte MAP_NBG2
.L_fill_map_palette_0602A7E4:
    .4byte fill_map_palette
.L_pool_0602A7E8:
    .4byte MAP_NBG2_RIGHT
.L_pool_0602A7EC:
    .4byte CHARS_TEXT
.L_mode_pictures_0602A7F0:
    .4byte mode_pictures
.L_draw_picture_0602A7F4:
    .4byte draw_picture
.L_pool_0602A7F8:
    .4byte MAP_NBG3
.L_clear_box_0602A7FC:
    .4byte clear_box
