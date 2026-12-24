/* fill_bytes: CCE's 06008E48-06008E5F
 * Fills r6 bytes at r4 with r5. C's memset. */
    .global fill_bytes
fill_bytes:
    mov #0x0, r7
    mov r7, r3
    cmp/hs r6, r3
    bt/s .L_06008E5C
    mov r4, r0
.L_06008E52:
    add #0x1, r7
    mov.b r5, @r0
    cmp/hs r6, r7
    bf/s .L_06008E52
    add #0x1, r0
.L_06008E5C:
    rts
    mov r4, r0
