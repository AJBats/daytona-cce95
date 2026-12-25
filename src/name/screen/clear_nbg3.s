/* clear_nbg3: CCE's 0602CD0C-0602CD63
 * Fills NBG3's maps with the character at 25E10000. */
    .global clear_nbg3
clear_nbg3:
    sts.l pr, @-r15
    mov.l .L_pool_0602CD58, r5
    mov.l .L_pool_0602CD5C, r4
    bsr fill_map_char
    mov #0x10, r6
    mov #0x10, r6
    mov.l .L_pool_0602CD58, r5
    mov.l .L_pool_0602CD60, r4
    bra fill_map_char
    lds.l @r15+, pr
.L_wpool_0602CD20:
    .2byte 0x07FF
    .2byte 0xFFFF
    .balign 4
.L_pool_0602CD24:
    .4byte VDP2_MPABN2
.L_pool_0602CD28:
    .4byte VDP2_MPCDN2
.L_pool_0602CD2C:
    .4byte VDP2_MPABN3
.L_pool_0602CD30:
    .4byte VDP2_MPCDN3
.L_pool_0602CD34:
    .4byte VDP2_SCXIN0
.L_pool_0602CD38:
    .4byte VDP2_SCYIN0
.L_pool_0602CD3C:
    .4byte VDP2_SCXIN1
.L_pool_0602CD40:
    .4byte VDP2_SCXN2
.L_pool_0602CD44:
    .4byte VDP2_SCYN2
.L_pool_0602CD48:
    .4byte VDP2_SCXN3
.L_pool_0602CD4C:
    .4byte VDP2_SCYN3
.L_pool_0602CD50:
    .4byte MAP_NBG2
.L_pool_0602CD54:
    .4byte MAP_NBG2_RIGHT
.L_pool_0602CD58:
    .4byte CHARS_CAR_1
.L_pool_0602CD5C:
    .4byte MAP_NBG3
.L_pool_0602CD60:
    .4byte MAP_NBG3_RIGHT
