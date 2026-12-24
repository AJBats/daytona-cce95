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
