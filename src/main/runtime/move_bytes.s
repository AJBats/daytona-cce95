/* move_bytes: CCE's 06008F54-06008F97
 * Copies r6 bytes from r5 to r4, right also where they overlap. C's memmove. */
    .global move_bytes
move_bytes:
    cmp/eq r5, r4
    bt .L_06008F92
    cmp/hs r5, r4
    bt/s .L_06008F78
    mov #0x0, r7
    mov r4, r1
    mov r5, r0
    cmp/hs r6, r7
    bt/s .L_06008F92
    mov r7, r5
.L_06008F68:
    mov.b @r0+, r3
    add #0x1, r5
    mov.b r3, @r1
    cmp/hs r6, r5
    bf/s .L_06008F68
    add #0x1, r1
    bra .L_06008F92
    nop
.L_06008F78:
    mov r4, r1
    add r6, r1
    mov r5, r0
    add r6, r0
    cmp/hs r6, r7
    bt/s .L_06008F92
    mov r7, r5
.L_06008F86:
    add #-0x1, r0
    mov.b @r0, r3
    add #0x1, r5
    cmp/hs r6, r5
    bf/s .L_06008F86
    mov.b r3, @-r1
.L_06008F92:
    rts
    mov r4, r0
    .2byte 0x0000
