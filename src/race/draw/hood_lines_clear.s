/* hood_lines_clear: CCE's 0602E928-0602E987
 * Moves all the lines of the hood's screen out of sight. */
    .global hood_lines_clear
hood_lines_clear:
    mov.l .L_pool_0602E980, r6
    mov #0x0, r5
    mov.w .L_wpool_0602E94E, r7
    mov.l .L_pool_0602E984, r4
.L_0602E930:
    mov.l r4, @r6
    add #0x2, r5
    add #0x4, r6
    extu.w r5, r3
    mov.l r4, @r6
    cmp/ge r7, r3
    bf/s .L_0602E930
    add #0x4, r6
    rts
    nop
.L_wpool_0602E944:
    .2byte 0x30A0
.L_wpool_0602E946:
    .2byte 0x3850
.L_wpool_0602E948:
    .2byte 0x1000
.L_wpool_0602E94A:
    .2byte 0x0134
.L_CAR_IMPACT_SIDES_0602E94C:
    .2byte CAR_IMPACT_SIDES
.L_wpool_0602E94E:
    .2byte 0x00E0
    .balign 4
.L_pool_0602E950:
    .4byte HOOD_MAP
.L_pool_0602E954:
    .4byte SECOND_HOOD_MAP
.L_pool_0602E958:
    .4byte HOOD_SCREEN
.L_put_tiles_added_0602E95C:
    .4byte put_tiles_added
.L_pool_0602E960:
    .4byte HOOD_DAMAGE
.L_CAMERA_CAR_0602E964:
    .4byte CAMERA_CAR
.L_TWO_PLAYER_0602E968:
    .4byte TWO_PLAYER
.L_pool_0602E96C:
    .4byte SHARED_LINK_PLAYER
.L_pool_0602E970:
    .4byte UNDER_ROOF_CHANGED
.L_pool_0602E974:
    .4byte UNDER_ROOF
.L_pool_0602E978:
    .4byte HOOD_SCREEN + 14*0x80
.L_clear_tiles_0602E97C:
    .4byte clear_tiles
.L_pool_0602E980:
    .4byte HOOD_LINES
.L_pool_0602E984:
    .4byte 0x00E00000
