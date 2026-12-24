/* compare_bytes: CCE's 06008F20-06008F53
 * Compares r6 bytes at r4 and r5. C's memcmp. */
    .global compare_bytes
compare_bytes:
    tst r6, r6
    bf/s .L_06008F2A
    mov r4, r7
    rts
    mov #0x0, r0
.L_06008F2A:
    mov #0x0, r4
    mov r4, r3
    cmp/hs r6, r3
    bt .L_06008F40
.L_06008F32:
    mov.b @r7+, r3
    mov.b @r5+, r2
    cmp/eq r2, r3
    bf .L_06008F40
    add #0x1, r4
    cmp/hs r6, r4
    bf .L_06008F32
.L_06008F40:
    mov r7, r0
    add #-0x1, r0
    mov.b @r0, r0
    add #-0x1, r5
    mov.b @r5, r3
    extu.b r0, r0
    extu.b r3, r3
    sub r3, r0
    rts
    nop
