/* unused_clear_nbg2: CCE's 0602CCFC-0602CD0B
 * Clears NBG2's maps, palette 10. */
    .global unused_clear_nbg2
unused_clear_nbg2:
    sts.l pr, @-r15
    mov.l .L_pool_0602CD50, r4
    bsr unused_fill_map_palette
    mov #0x10, r5
    mov.l .L_pool_0602CD54, r4
    mov #0x10, r5
    bra unused_fill_map_palette
    lds.l @r15+, pr
