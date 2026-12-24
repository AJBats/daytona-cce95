/* clear_words: CCE's 0602816C-06028183
 * Clears r5 words from r4. */
    .global clear_words
clear_words:
    mov #0x0, r7
    cmp/pl r5
    bf/s .L_0602817E
    mov r7, r6
.L_06028174:
    mov.w r7, @r4
    add #0x1, r6
    cmp/ge r5, r6
    bf/s .L_06028174
    add #0x2, r4
.L_0602817E:
    rts
    nop
    .2byte 0x0000
