/* copy_bytes: CCE's 0602CB1E-0602CB37
 * Copies r6 bytes from r4 to r5. */
    .global copy_bytes
copy_bytes:
    mov r4, r7
    mov #0x0, r4
    mov r4, r3
    cmp/hs r6, r3
    bt .L_0602CB34
.L_0602CB28:
    mov.b @r7+, r3
    add #0x1, r4
    mov.b r3, @r5
    cmp/hs r6, r4
    bf/s .L_0602CB28
    add #0x1, r5
.L_0602CB34:
    rts
    nop
