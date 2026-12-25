/* unused_print_long: CCE's 06006CEA-06006E57
 * Prints r4, a long with its sign, in digits. */
    .global unused_print_long
unused_print_long:
    cmp/pz r4
    mov.l r14, @-r15
    mov.l r13, @-r15
    mov.l r12, @-r15
    mov.l r11, @-r15
    mov.l r10, @-r15
    mov.l r9, @-r15
    mov.l r8, @-r15
    sts.l pr, @-r15
    mov.l .L_text_palette_06006E48, r12
    bt .L_06006D0A
    mov.w @r12, r3
    neg r4, r4
    add #0x2D, r3
    mov.w r3, @r5
    add #0x2, r5
.L_06006D0A:
    mov #0x0, r6
    mov.l .L_pool_06006E4C, r14
    mov #0x8, r9
    mov r6, r13
    mov r6, r10
    mov r6, r7
    mov #0x1, r11
    mov #0xA, r6
.L_06006D1A:
    mov r4, r1
    mov.l .L_divide_unsigned_06006E50, r2
    jsr @r2
    mov r14, r0
    mov r0, r1
    mov.l .L_modulo_unsigned_06006E54, r3
    jsr @r3
    mov r6, r0
    extu.b r13, r1
    tst r1, r1
    bf/s .L_06006D3E
    mov r0, r8
    extu.b r8, r2
    tst r2, r2
    bf .L_06006D3E
    extu.w r7, r0
    cmp/eq #0x7, r0
    bf .L_06006D4E
.L_06006D3E:
    mov r11, r13
    mov.w @r12, r3
    add #0x1, r10
    add #0x30, r8
    extu.b r8, r8
    add r3, r8
    mov.w r8, @r5
    add #0x2, r5
.L_06006D4E:
    mov r6, r0
    mov.l .L_divide_unsigned_06006E50, r3
    jsr @r3
    mov r14, r1
    mov r0, r14
    mov.l .L_divide_unsigned_06006E50, r2
    add #0x1, r7
    jsr @r2
    mov r4, r1
    mov.l .L_modulo_unsigned_06006E54, r3
    mov r0, r1
    jsr @r3
    mov r6, r0
    extu.b r13, r1
    tst r1, r1
    bf/s .L_06006D7C
    mov r0, r8
    extu.b r8, r2
    tst r2, r2
    bf .L_06006D7C
    extu.w r7, r0
    cmp/eq #0x7, r0
    bf .L_06006D8C
.L_06006D7C:
    mov.w @r12, r3
    add #0x1, r10
    mov r11, r13
    add #0x30, r8
    extu.b r8, r8
    add r3, r8
    mov.w r8, @r5
    add #0x2, r5
.L_06006D8C:
    mov.l .L_divide_unsigned_06006E50, r3
    mov r6, r0
    jsr @r3
    mov r14, r1
    mov.l .L_divide_unsigned_06006E50, r2
    mov r0, r14
    add #0x1, r7
    jsr @r2
    mov r4, r1
    mov r0, r1
    mov.l .L_modulo_unsigned_06006E54, r3
    jsr @r3
    mov r6, r0
    extu.b r13, r1
    tst r1, r1
    bf/s .L_06006DBA
    mov r0, r8
    extu.b r8, r2
    tst r2, r2
    bf .L_06006DBA
    extu.w r7, r0
    cmp/eq #0x7, r0
    bf .L_06006DCA
.L_06006DBA:
    mov r11, r13
    mov.w @r12, r3
    add #0x1, r10
    add #0x30, r8
    extu.b r8, r8
    add r3, r8
    mov.w r8, @r5
    add #0x2, r5
.L_06006DCA:
    mov r6, r0
    mov.l .L_divide_unsigned_06006E50, r3
    jsr @r3
    mov r14, r1
    mov r0, r14
    mov.l .L_divide_unsigned_06006E50, r2
    add #0x1, r7
    jsr @r2
    mov r4, r1
    mov.l .L_modulo_unsigned_06006E54, r3
    mov r0, r1
    jsr @r3
    mov r6, r0
    extu.b r13, r1
    tst r1, r1
    bf/s .L_06006DF8
    mov r0, r8
    extu.b r8, r2
    tst r2, r2
    bf .L_06006DF8
    extu.w r7, r0
    cmp/eq #0x7, r0
    bf .L_06006E08
.L_06006DF8:
    mov.w @r12, r3
    add #0x1, r10
    mov r11, r13
    add #0x30, r8
    extu.b r8, r8
    add r3, r8
    mov.w r8, @r5
    add #0x2, r5
.L_06006E08:
    mov.l .L_divide_unsigned_06006E50, r3
    mov r6, r0
    jsr @r3
    mov r14, r1
    add #0x1, r7
    extu.w r7, r2
    cmp/ge r9, r2
    bf/s .L_06006D1A
    mov r0, r14
    extu.w r10, r2
    cmp/gt r9, r2
    bt/s .L_06006E32
    mov r5, r4
.L_06006E22:
    add #0x1, r10
    mov.w @r12, r3
    extu.w r10, r2
    add #0x20, r3
    cmp/gt r9, r2
    mov.w r3, @r5
    bf/s .L_06006E22
    add #0x2, r5
.L_06006E32:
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
.L_text_palette_06006E48:
    .4byte text_palette
.L_pool_06006E4C:
    .4byte 0x00989680
.L_divide_unsigned_06006E50:
    .4byte divide_unsigned
.L_modulo_unsigned_06006E54:
    .4byte modulo_unsigned
