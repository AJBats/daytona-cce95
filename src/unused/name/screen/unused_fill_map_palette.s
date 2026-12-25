/* unused_fill_map_palette: CCE's 0602C8DA-0602C8FD
 * Fills a map (1000h bytes at r4) with empty cells of palette r5. */
    .global unused_fill_map_palette
unused_fill_map_palette:
    shlr2 r5
    shlr2 r5
    mov #0xF, r3
    and r3, r5
    shll8 r5
    shll2 r5
    shll2 r5
    mov r4, r6
    mov.w .L_wpool_0602C98A, r4
.L_0602C8EC:
    mov.w r5, @r6
    add #-0x2, r4
    add #0x2, r6
    tst r4, r4
    mov.w r5, @r6
    bf/s .L_0602C8EC
    add #0x2, r6
    rts
    nop
