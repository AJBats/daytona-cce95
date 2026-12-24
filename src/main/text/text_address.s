/* text_address: CCE's 06006888-0600689D
 * r0 = where column r4, row r5 of the text screen is in the VDP2's memory (25E6C000 on). */
    .global text_address
text_address:
    mov.l .L_pool_06006978, r3
    exts.w r4, r0
    shll r0
    exts.w r5, r5
    shll2 r5
    shll2 r5
    shll2 r5
    shll r5
    add r5, r0
    rts
    add r3, r0
