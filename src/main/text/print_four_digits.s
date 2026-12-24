/* print_four_digits: CCE's 06007018-0600708F
 * Prints r4 as four digits, zeros too. */
    .global print_four_digits
print_four_digits:
    mov.l r14, @-r15
    mov #0xA, r6
    mov.w .L_wpool_0600711A, r7
    mov #0x0, r14
    mov.l r13, @-r15
    mov.l r12, @-r15
    mov.l r11, @-r15
    mov #0x4, r11
    mov.l .L_text_palette_06007120, r13
    sts.l pr, @-r15
.L_0600702C:
    mov.l .L_divide_unsigned_06007124, r3
    mov r4, r1
    jsr @r3
    mov r7, r0
    mov.l .L_modulo_unsigned_06007128, r2
    mov r0, r1
    jsr @r2
    mov r6, r0
    mov.w @r13, r2
    mov r7, r1
    mov.l .L_divide_unsigned_06007124, r3
    mov r0, r12
    add #0x30, r12
    extu.b r12, r12
    add r2, r12
    mov r6, r0
    mov.w r12, @r5
    jsr @r3
    add #0x2, r5
    mov r0, r7
    mov.l .L_divide_unsigned_06007124, r2
    jsr @r2
    mov r4, r1
    mov r0, r1
    mov.l .L_modulo_unsigned_06007128, r3
    jsr @r3
    mov r6, r0
    mov r0, r12
    mov.w @r13, r3
    mov r7, r1
    mov.l .L_divide_unsigned_06007124, r2
    add #0x30, r12
    extu.b r12, r12
    add r3, r12
    mov.w r12, @r5
    mov r6, r0
    jsr @r2
    add #0x2, r5
    add #0x2, r14
    extu.w r14, r3
    cmp/ge r11, r3
    bf/s .L_0600702C
    mov r0, r7
    mov r5, r0
    lds.l @r15+, pr
    mov.l @r15+, r11
    mov.l @r15+, r12
    mov.l @r15+, r13
    rts
    mov.l @r15+, r14
