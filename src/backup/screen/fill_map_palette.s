/* fill_map_palette: CCE's 0602B7BA-0602B7DD
 * Fills a map (1000h bytes at r4) with empty cells of palette r5. */
    .global fill_map_palette
fill_map_palette:
    shlr2 r5
    shlr2 r5
    mov #0xF, r3
    and r3, r5
    shll8 r5
    shll2 r5
    shll2 r5
    mov r4, r6
    mov.w .L_wpool_0602B86A, r4
.L_0602B7CC:
    mov.w r5, @r6
    add #-0x2, r4
    add #0x2, r6
    tst r4, r4
    mov.w r5, @r6
    bf/s .L_0602B7CC
    add #0x2, r6
    rts
    nop
.L_wpool_0602B86A:
    .2byte 0x1000
    .balign 4
.L_pool_0602B870:
    .4byte VDP2_WPSX0
.L_pool_0602B874:
    .4byte VDP2_WPSY0
.L_pool_0602B878:
    .4byte VDP2_WPEX0
