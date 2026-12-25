/* fill_map_palette: CCE's 06029B84-06029BA7
 * The same code as the backup program's fill_map_palette.
 * Nothing in the program leads here. */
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
    mov.w .L_wpool_06029C2E, r4
.L_06029B96:
    add #-0x2, r4
    mov.w r5, @r6
    tst r4, r4
    add #0x2, r6
    mov.w r5, @r6
    bf/s .L_06029B96
    add #0x2, r6
    rts
    nop
