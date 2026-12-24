/* print_digit: CCE's 06007090-060070BD
 * Prints r4, one digit with its sign. */
    .global print_digit
print_digit:
    mov.l .L_text_palette_06007120, r7
    cmp/pz r4
    bt/s .L_060070AC
    mov.w @r7, r6
    add #0x2D, r6
    neg r4, r4
    mov.w r6, @r5
    add #0x2, r5
    mov.w @r7, r2
    add r2, r4
    add #0x30, r4
    mov.w r4, @r5
    bra .L_060070BA
    add #0x2, r5
.L_060070AC:
    add r6, r4
    add #0x30, r4
    mov.w r4, @r5
    add #0x2, r5
    mov.w @r7, r3
    add #0x20, r3
    mov.w r3, @r5
.L_060070BA:
    rts
    mov r5, r0
