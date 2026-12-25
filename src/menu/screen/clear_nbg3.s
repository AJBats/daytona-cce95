/* clear_nbg3: CCE's 06028F34-06028F8B
 * Fills NBG3's maps with the character at 25E10000. */
    .global clear_nbg3
clear_nbg3:
    sts.l pr, @-r15
    mov.l .L_pool_06028F80, r5
    mov.l .L_pool_06028F84, r4
    bsr fill_map_char
    mov #0x10, r6
    mov #0x10, r6
    mov.l .L_pool_06028F80, r5
    mov.l .L_pool_06028F88, r4
    bra fill_map_char
    lds.l @r15+, pr
.L_wpool_06028F48:
    .2byte 0x07FF
    .2byte 0xFFFF
    .balign 4
.L_pool_06028F4C:
    .4byte VDP2_MPABN2
.L_pool_06028F50:
    .4byte VDP2_MPCDN2
.L_pool_06028F54:
    .4byte VDP2_MPABN3
.L_pool_06028F58:
    .4byte VDP2_MPCDN3
.L_pool_06028F5C:
    .4byte VDP2_SCXIN0
.L_pool_06028F60:
    .4byte VDP2_SCYIN0
.L_pool_06028F64:
    .4byte VDP2_SCXIN1
.L_pool_06028F68:
    .4byte VDP2_SCXN2
.L_pool_06028F6C:
    .4byte VDP2_SCYN2
.L_pool_06028F70:
    .4byte VDP2_SCXN3
.L_pool_06028F74:
    .4byte VDP2_SCYN3
.L_pool_06028F78:
    .4byte MAP_NBG2
.L_pool_06028F7C:
    .4byte MAP_NBG2_RIGHT
.L_pool_06028F80:
    .4byte CHARS_CAR_1
.L_pool_06028F84:
    .4byte MAP_NBG3
.L_pool_06028F88:
    .4byte MAP_NBG3_RIGHT
