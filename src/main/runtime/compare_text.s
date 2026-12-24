/* compare_text: CCE's 06009640-0600967F
 * Compares at most r6 characters of r4 and r5. C's strncmp. */
    .global compare_text
compare_text:
    tst r6, r6
    bf/s .L_0600964A
    mov r5, r7
    rts
    mov #0x0, r0
.L_0600964A:
    mov #0x0, r5
    mov r5, r3
    cmp/hs r6, r3
    bt .L_0600966A
.L_06009652:
    mov.b @r4+, r3
    mov.b @r7+, r2
    cmp/eq r2, r3
    bf .L_0600966A
    mov r4, r2
    add #-0x1, r2
    mov.b @r2, r3
    tst r3, r3
    bt .L_0600966A
    add #0x1, r5
    cmp/hs r6, r5
    bf .L_06009652
.L_0600966A:
    mov r4, r0
    add #-0x1, r0
    add #-0x1, r7
    mov.b @r0, r0
    extu.b r0, r0
    mov.b @r7, r3
    extu.b r3, r3
    sub r3, r0
    rts
    nop
    .2byte 0x0000
