/* unused_sine_cosine: CCE's 0602FFF4-0603000B
 * r5 = the sine of r5 and r6 its cosine, 65536 to the turn, from the table; r0 = minus the sine. */
    .global unused_sine_cosine
unused_sine_cosine:
    mov.l .L_pool_06030054, r0
    add #0x8, r5
    and r0, r5
    mov.l .L_sine_table_06030058, r0
    shlr2 r5
    add r5, r0
    mov.w @r0+, r5
    mov.w @r0+, r6
    shll2 r5
    shll2 r6
    rts
    neg r5, r0
