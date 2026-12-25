/* clear_nbg2: CCE's 0602BBDC-0602BBEB
 * Clears NBG2's maps, palette 10. */
    .global clear_nbg2
clear_nbg2:
    sts.l pr, @-r15
    mov.l .L_pool_0602BC30, r4
    bsr fill_map_palette
    mov #0x10, r5
    mov.l .L_pool_0602BC34, r4
    mov #0x10, r5
    bra fill_map_palette
    lds.l @r15+, pr
    .balign 4
.L_pool_0602BC04:
    .4byte VDP2_MPABN2
.L_pool_0602BC08:
    .4byte VDP2_MPCDN2
.L_pool_0602BC0C:
    .4byte VDP2_MPABN3
.L_pool_0602BC10:
    .4byte VDP2_MPCDN3
.L_pool_0602BC30:
    .4byte MAP_NBG2
.L_pool_0602BC34:
    .4byte MAP_NBG2_RIGHT
