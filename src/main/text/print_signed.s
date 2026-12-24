/* print_signed: CCE's 06006E58-06007017
 * Prints r4 with its sign in up to five digits, filled up with spaces. */
    .global print_signed
print_signed:
    mov.l r14, @-r15
    cmp/pz r4
    mov.l r13, @-r15
    mov.l r12, @-r15
    mov.l r11, @-r15
    mov.l r10, @-r15
    mov.l r9, @-r15
    mov.l r8, @-r15
    sts.l pr, @-r15
    mov.l .L_text_palette_06006E8C, r11
    bt .L_06006E78
    neg r4, r4
    mov.w @r11, r3
    add #0x2D, r3
    mov.w r3, @r5
    add #0x2, r5
.L_06006E78:
    mov.w .L_wpool_06006E88, r13
    mov #0x0, r6
    mov r6, r12
    mov r6, r10
    mov r6, r7
    mov #0x1, r14
    bra .L_06006F8A
    mov #0xA, r6
.L_wpool_06006E88:
    .2byte 0x2710
    .2byte 0xFFFF
    .balign 4
.L_text_palette_06006E8C:
    .4byte text_palette
.L_06006E90:
    mov.l .L_divide_unsigned_06007010, r3
    mov r4, r1
    jsr @r3
    mov r13, r0
    mov.l .L_modulo_unsigned_06007014, r2
    mov r0, r1
    jsr @r2
    mov r6, r0
    extu.b r12, r1
    tst r1, r1
    bf/s .L_06006EB4
    mov r0, r9
    extu.b r9, r2
    tst r2, r2
    bf .L_06006EB4
    extu.w r7, r0
    cmp/eq #0x4, r0
    bf .L_06006EC4
.L_06006EB4:
    mov.w @r11, r3
    add #0x1, r10
    mov r14, r12
    add #0x30, r9
    extu.b r9, r9
    add r3, r9
    mov.w r9, @r5
    add #0x2, r5
.L_06006EC4:
    mov.l .L_divide_unsigned_06007010, r3
    mov r6, r0
    jsr @r3
    mov r13, r1
    mov.l .L_divide_unsigned_06007010, r2
    mov r0, r13
    add #0x1, r7
    jsr @r2
    mov r4, r1
    mov r0, r1
    mov.l .L_modulo_unsigned_06007014, r3
    jsr @r3
    mov r6, r0
    extu.b r12, r1
    tst r1, r1
    bf/s .L_06006EF2
    mov r0, r9
    extu.b r9, r2
    tst r2, r2
    bf .L_06006EF2
    extu.w r7, r0
    cmp/eq #0x4, r0
    bf .L_06006F02
.L_06006EF2:
    mov r14, r12
    mov.w @r11, r3
    add #0x1, r10
    add #0x30, r9
    extu.b r9, r9
    add r3, r9
    mov.w r9, @r5
    add #0x2, r5
.L_06006F02:
    mov r6, r0
    mov.l .L_divide_unsigned_06007010, r3
    jsr @r3
    mov r13, r1
    mov r0, r13
    mov.l .L_divide_unsigned_06007010, r2
    add #0x1, r7
    jsr @r2
    mov r4, r1
    mov.l .L_modulo_unsigned_06007014, r3
    mov r0, r1
    jsr @r3
    mov r6, r0
    extu.b r12, r1
    tst r1, r1
    bf/s .L_06006F30
    mov r0, r9
    extu.b r9, r2
    tst r2, r2
    bf .L_06006F30
    extu.w r7, r0
    cmp/eq #0x4, r0
    bf .L_06006F40
.L_06006F30:
    mov.w @r11, r3
    add #0x1, r10
    mov r14, r12
    add #0x30, r9
    extu.b r9, r9
    add r3, r9
    mov.w r9, @r5
    add #0x2, r5
.L_06006F40:
    mov.l .L_divide_unsigned_06007010, r3
    mov r6, r0
    jsr @r3
    mov r13, r1
    mov.l .L_divide_unsigned_06007010, r2
    mov r0, r13
    add #0x1, r7
    jsr @r2
    mov r4, r1
    mov r0, r1
    mov.l .L_modulo_unsigned_06007014, r3
    jsr @r3
    mov r6, r0
    extu.b r12, r1
    tst r1, r1
    bf/s .L_06006F6E
    mov r0, r9
    extu.b r9, r2
    tst r2, r2
    bf .L_06006F6E
    extu.w r7, r0
    cmp/eq #0x4, r0
    bf .L_06006F7E
.L_06006F6E:
    mov r14, r12
    mov.w @r11, r3
    add #0x1, r10
    add #0x30, r9
    extu.b r9, r9
    add r3, r9
    mov.w r9, @r5
    add #0x2, r5
.L_06006F7E:
    mov r6, r0
    mov.l .L_divide_unsigned_06007010, r3
    jsr @r3
    mov r13, r1
    mov r0, r13
    add #0x1, r7
.L_06006F8A:
    extu.w r7, r2
    cmp/ge r14, r2
    bt .L_06006F94
    bra .L_06006E90
    nop
.L_06006F94:
    mov #0x5, r9
    extu.w r7, r2
    cmp/ge r9, r2
    bt .L_06006FE2
.L_06006F9C:
    mov.l .L_divide_unsigned_06007010, r2
    mov r4, r1
    jsr @r2
    mov r13, r0
    mov.l .L_modulo_unsigned_06007014, r3
    mov r0, r1
    jsr @r3
    mov r6, r0
    extu.b r12, r1
    tst r1, r1
    bf/s .L_06006FC0
    mov r0, r8
    extu.b r8, r2
    tst r2, r2
    bf .L_06006FC0
    extu.w r7, r0
    cmp/eq #0x4, r0
    bf .L_06006FD0
.L_06006FC0:
    mov.w @r11, r3
    add #0x1, r10
    mov r14, r12
    add #0x30, r8
    extu.b r8, r8
    add r3, r8
    mov.w r8, @r5
    add #0x2, r5
.L_06006FD0:
    mov.l .L_divide_unsigned_06007010, r3
    mov r6, r0
    jsr @r3
    mov r13, r1
    add #0x1, r7
    extu.w r7, r2
    cmp/ge r9, r2
    bf/s .L_06006F9C
    mov r0, r13
.L_06006FE2:
    extu.w r10, r2
    cmp/gt r9, r2
    bt/s .L_06006FFA
    mov r5, r4
.L_06006FEA:
    add #0x1, r10
    mov.w @r11, r3
    extu.w r10, r2
    add #0x20, r3
    cmp/gt r9, r2
    mov.w r3, @r5
    bf/s .L_06006FEA
    add #0x2, r5
.L_06006FFA:
    mov r4, r0
    lds.l @r15+, pr
    mov.l @r15+, r8
    mov.l @r15+, r9
    mov.l @r15+, r10
    mov.l @r15+, r11
    mov.l @r15+, r12
    mov.l @r15+, r13
    rts
    mov.l @r15+, r14
    .2byte 0xFFFF
    .balign 4
.L_divide_unsigned_06007010:
    .4byte divide_unsigned
.L_modulo_unsigned_06007014:
    .4byte modulo_unsigned
