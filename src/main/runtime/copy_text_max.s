/* copy_text_max: CCE's 06009680-060096B3
 * Copies at most r6 characters from r5 to r4 and fills up with zeros. C's strncpy. */
    .global copy_text_max
copy_text_max:
    mov.l r13, @-r15
    mov r4, r7
    mov r5, r1
    mov #0x0, r13
    bra .L_06009694
    mov r13, r5
.L_0600968C:
    mov.b @r1+, r3
    add #0x1, r5
    mov.b r3, @r7
    add #0x1, r7
.L_06009694:
    cmp/hs r6, r5
    bt .L_0600969E
    mov.b @r1, r3
    tst r3, r3
    bf .L_0600968C
.L_0600969E:
    cmp/hs r6, r5
    bt .L_060096AC
.L_060096A2:
    add #0x1, r5
    mov.b r13, @r7
    cmp/hs r6, r5
    bf/s .L_060096A2
    add #0x1, r7
.L_060096AC:
    mov r4, r0
    rts
    mov.l @r15+, r13
    .2byte 0x0000
