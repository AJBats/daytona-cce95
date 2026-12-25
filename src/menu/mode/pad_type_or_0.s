/* pad_type_or_0: CCE's 0602A8EE-0602A953
 * The type of pad r4 (060131C4) if it is one the menu knows (02, 13, 15 or 16), else 0. The menu
 * skips 2P when pad 1's is 0. */
    .global pad_type_or_0
pad_type_or_0:
    exts.b r4, r6
    mov.l .L_pool_0602A950, r3
    add r3, r6
    mov.b @r6, r5
    extu.b r5, r0
    cmp/eq #0x2, r0
    bt/s .L_0602A910
    mov r0, r5
    mov r5, r0
    cmp/eq #0x13, r0
    bt .L_0602A910
    mov r5, r0
    cmp/eq #0x15, r0
    bt .L_0602A910
    mov r5, r0
    cmp/eq #0x16, r0
    bf .L_0602A914
.L_0602A910:
    rts
    mov.b @r6, r0
.L_0602A914:
    mov #0x0, r0
    rts
    nop
    .2byte 0xFFFF
    .balign 4
.L_pool_0602A91C:
    .4byte CHARS_TEXT
.L_pool_0602A920:
    .4byte TITLED_MODES_SIZE
.L_pool_0602A924:
    .4byte TITLED_MODES_CHARS
.L_copy_bytes_0602A928:
    .4byte copy_bytes
.L_draw_picture_0602A92C:
    .4byte draw_picture
.L_mode_pictures_0602A930:
    .4byte mode_pictures
.L_pool_0602A934:
    .4byte MAP_NBG3
.L_pool_0602A938:
    .4byte TITLED_ARCADE_MAP
.L_pool_0602A93C:
    .4byte TITLED_TIME_ATTACK_MAP
.L_pool_0602A940:
    .4byte TITLED_TWO_PLAYER_MAP
.L_pool_0602A944:
    .4byte TITLED_LINK_MAP
.L_pool_0602A948:
    .4byte TITLED_RECORDS_MAP
.L_pool_0602A94C:
    .4byte TITLED_OPTIONS_MAP
.L_pool_0602A950:
    .4byte main_pad_types
