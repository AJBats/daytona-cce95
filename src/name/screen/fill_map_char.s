/* fill_map_char: CCE's 0602CAF0-0602CB1D
 * Fills a map with one character: the one at VRAM address r5, palette r6. */
    .global fill_map_char
fill_map_char:
    mov.w .L_wpool_0602CC3C, r2
    shlr8 r6
    mov #0x7, r3
    and r3, r6
    shll8 r6
    shll2 r6
    shll2 r6
    shlr2 r5
    shlr2 r5
    shlr r5
    and r2, r5
    or r6, r5
    mov r4, r6
    mov.w .L_wpool_0602CC3E, r4
.L_0602CB0C:
    mov.w r5, @r6
    add #-0x2, r4
    add #0x2, r6
    tst r4, r4
    mov.w r5, @r6
    bf/s .L_0602CB0C
    add #0x2, r6
    rts
    nop
