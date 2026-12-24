/* print_fixed: CCE's 060070BE-0600712F
 * Prints r4, a 16.16 number: its whole part, a point and four decimals. */
    .global print_fixed
print_fixed:
    mov.l r14, @-r15
    sts.l pr, @-r15
    mov r4, r14
    sts.l macl, @-r15
    cmp/pz r14
    add #-0x4, r15
    bt .L_060070D8
    mov.l .L_text_palette_06007120, r1
    neg r14, r14
    mov.w @r1, r3
    add #0x2D, r3
    mov.w r3, @r5
    add #0x2, r5
.L_060070D8:
    mov r14, r4
    cmp/pz r4
    bt .L_060070E2
    mov.l .L_pool_0600712C, r3
    add r3, r4
.L_060070E2:
    shlr16 r4
    bsr print_signed
    exts.w r4, r4
    mov.l .L_text_palette_06007120, r1
    mov r0, r5
    mov.l .L_pool_0600712C, r3
    mov.w @r1, r2
    add #0x2E, r2
    and r3, r14
    mov.w r2, @r5
    mov.w .L_wpool_0600711C, r2
    mul.l r2, r14
    sts macl, r14
    cmp/pz r14
    bt/s .L_06007106
    add #0x2, r5
    mov.l .L_pool_0600712C, r1
    add r1, r14
.L_06007106:
    shlr16 r14
    exts.w r14, r14
    mov.l r14, @r15
    bsr print_four_digits
    mov r14, r4
    add #0x4, r15
    lds.l @r15+, macl
    lds.l @r15+, pr
    rts
    mov.l @r15+, r14
.L_wpool_0600711A:
    .2byte 0x03E8
.L_wpool_0600711C:
    .2byte 0x2710
    .2byte 0xFFFF
    .balign 4
.L_text_palette_06007120:
    .4byte text_palette
.L_divide_unsigned_06007124:
    .4byte divide_unsigned
.L_modulo_unsigned_06007128:
    .4byte modulo_unsigned
.L_pool_0600712C:
    .4byte 0x0000FFFF
