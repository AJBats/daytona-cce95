/* clear_song_name: CCE's 06031DEA-06031E8B
 * Clears the song name of the sound page's row r4 (0C-12). */
    .global clear_song_name
clear_song_name:
    exts.b r4, r0
    mov.l r14, @-r15
    cmp/eq #0xC, r0
    sts.l pr, @-r15
    bt/s .L_06031E48
    mov #0x1, r5
    cmp/eq #0xD, r0
    bt .L_06031E4C
    cmp/eq #0xE, r0
    bt .L_06031E50
    cmp/eq #0xF, r0
    bt .L_06031E54
    cmp/eq #0x10, r0
    bt .L_06031E58
    cmp/eq #0x11, r0
    bt .L_06031E5C
    cmp/eq #0x12, r0
    bt .L_06031E60
    bra .L_06031E64
    nop
.L_wpool_06031E12:
    .2byte 0x2000
.L_wpool_06031E14:
    .2byte 0x0400
.L_wpool_06031E16:
    .2byte 0x0100
.L_wpool_06031E18:
    .2byte 0x0200
.L_wpool_06031E1A:
    .2byte 0x0800
    .balign 4
.L_pool_06031E1C:
    .4byte main_play_sound
.L_pad_layout_group_06031E20:
    .4byte pad_layout_group
.L_pool_06031E24:
    .4byte main_pads
.L_select_state_06031E28:
    .4byte select_state
.L_pool_06031E2C:
    .4byte VDP2_BGON
.L_clear_layers_06031E30:
    .4byte clear_layers
.L_pool_06031E34:
    .4byte OPT_ROWS_SIZE
.L_pool_06031E38:
    .4byte CHARS_OPTIONS
.L_pool_06031E3C:
    .4byte OPT_ROWS_CHARS
.L_copy_bytes_06031E40:
    .4byte copy_bytes
.L_light_option_rows_06031E44:
    .4byte light_option_rows
.L_06031E48:
    bra .L_06031E66
    mov #0x1C, r14
.L_06031E4C:
    bra .L_06031E66
    mov #0x1F, r14
.L_06031E50:
    bra .L_06031E66
    mov #0x22, r14
.L_06031E54:
    bra .L_06031E66
    mov #0x25, r14
.L_06031E58:
    bra .L_06031E66
    mov #0x28, r14
.L_06031E5C:
    bra .L_06031E66
    mov #0x2C, r14
.L_06031E60:
    bra .L_06031E66
    mov #0x30, r14
.L_06031E64:
    mov #0x0, r5
.L_06031E66:
    extu.b r5, r5
    tst r5, r5
    bt .L_06031E86
    mov.l .L_pool_06031F88, r2
    mov #0x56, r6
    mov.w .L_wpool_06031F82, r5
    mov #0x10, r3
    mov.w .L_wpool_06031F80, r7
    add r14, r5
    mov.l .L_clear_box_06031F8C, r1
    add r14, r7
    mov.l r3, @-r15
    mov.l r2, @-r15
    jsr @r1
    mov #0x36, r4
    add #0x8, r15
.L_06031E86:
    lds.l @r15+, pr
    rts
    mov.l @r15+, r14
