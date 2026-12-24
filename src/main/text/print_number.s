/* print_number: CCE's 06006AE2-06006C2D
 * Prints r4, a word, in digits without leading zeros. */
    .global print_number
print_number:
    mov #0x0, r6
    mov.l r14, @-r15
    mov r6, r7
    mov.l r13, @-r15
    mov #0xC, r14
    mov.l r12, @-r15
    mov r6, r13
    mov.l r11, @-r15
    mov #0x9, r12
    mov.l .L_text_palette_06006B78, r6
    mov #0x1, r11
    mov.l r10, @-r15
    mov.l r9, @-r15
    sts.l pr, @-r15
    mov #0x4, r9
.L_06006B00:
    mov.l .L_shift_right_signed_06006B80, r3
    extu.w r4, r0
    jsr @r3
    extu.b r14, r1
    mov #0xF, r10
    and r0, r10
    extu.b r13, r0
    tst r0, r0
    bf .L_06006B1E
    extu.b r10, r1
    tst r1, r1
    bf .L_06006B1E
    extu.w r7, r0
    cmp/eq #0x3, r0
    bf .L_06006B36
.L_06006B1E:
    extu.b r10, r2
    cmp/gt r12, r2
    bt/s .L_06006B2A
    mov r11, r13
    bra .L_06006B2C
    add #0x30, r10
.L_06006B2A:
    add #0x37, r10
.L_06006B2C:
    mov.w @r6, r2
    extu.b r10, r10
    add r2, r10
    bra .L_06006B3C
    mov.w r10, @r5
.L_06006B36:
    mov.w @r6, r3
    add #0x20, r3
    mov.w r3, @r5
.L_06006B3C:
    mov.l .L_shift_right_signed_06006B80, r3
    add #0x2, r5
    add #-0x4, r14
    add #0x1, r7
    extu.w r4, r0
    jsr @r3
    extu.b r14, r1
    mov #0xF, r10
    and r0, r10
    extu.b r13, r0
    tst r0, r0
    bf .L_06006B60
    extu.b r10, r1
    tst r1, r1
    bf .L_06006B60
    extu.w r7, r0
    cmp/eq #0x3, r0
    bf .L_06006B84
.L_06006B60:
    extu.b r10, r2
    cmp/gt r12, r2
    bt/s .L_06006B6C
    mov r11, r13
    bra .L_06006B6E
    add #0x30, r10
.L_06006B6C:
    add #0x37, r10
.L_06006B6E:
    extu.b r10, r10
    mov.w @r6, r2
    add r2, r10
    bra .L_06006B8A
    mov.w r10, @r5
    .balign 4
.L_text_palette_06006B78:
    .4byte text_palette
.L_shift_right_06006B7C:
    .4byte shift_right
.L_shift_right_signed_06006B80:
    .4byte shift_right_signed
.L_06006B84:
    mov.w @r6, r3
    add #0x20, r3
    mov.w r3, @r5
.L_06006B8A:
    add #0x2, r5
    mov.l .L_shift_right_signed_06006CA8, r3
    add #-0x4, r14
    add #0x1, r7
    extu.w r4, r0
    jsr @r3
    extu.b r14, r1
    mov #0xF, r10
    and r0, r10
    extu.b r13, r0
    tst r0, r0
    bf .L_06006BAE
    extu.b r10, r1
    tst r1, r1
    bf .L_06006BAE
    extu.w r7, r0
    cmp/eq #0x3, r0
    bf .L_06006BC6
.L_06006BAE:
    extu.b r10, r2
    cmp/gt r12, r2
    bt/s .L_06006BBA
    mov r11, r13
    bra .L_06006BBC
    add #0x30, r10
.L_06006BBA:
    add #0x37, r10
.L_06006BBC:
    mov.w @r6, r2
    extu.b r10, r10
    add r2, r10
    bra .L_06006BCC
    mov.w r10, @r5
.L_06006BC6:
    mov.w @r6, r3
    add #0x20, r3
    mov.w r3, @r5
.L_06006BCC:
    mov.l .L_shift_right_signed_06006CA8, r3
    add #0x2, r5
    add #-0x4, r14
    add #0x1, r7
    extu.w r4, r0
    jsr @r3
    extu.b r14, r1
    mov #0xF, r10
    and r0, r10
    extu.b r13, r0
    tst r0, r0
    bf .L_06006BF0
    extu.b r10, r1
    tst r1, r1
    bf .L_06006BF0
    extu.w r7, r0
    cmp/eq #0x3, r0
    bf .L_06006C08
.L_06006BF0:
    extu.b r10, r2
    cmp/gt r12, r2
    bt/s .L_06006BFC
    mov r11, r13
    bra .L_06006BFE
    add #0x30, r10
.L_06006BFC:
    add #0x37, r10
.L_06006BFE:
    extu.b r10, r10
    mov.w @r6, r2
    add r2, r10
    bra .L_06006C0E
    mov.w r10, @r5
.L_06006C08:
    mov.w @r6, r3
    add #0x20, r3
    mov.w r3, @r5
.L_06006C0E:
    add #0x2, r5
    add #0x1, r7
    extu.w r7, r2
    cmp/ge r9, r2
    bt/s .L_06006C1E
    add #-0x4, r14
    bra .L_06006B00
    nop
.L_06006C1E:
    lds.l @r15+, pr
    mov.l @r15+, r9
    mov.l @r15+, r10
    mov.l @r15+, r11
    mov.l @r15+, r12
    mov.l @r15+, r13
    rts
    mov.l @r15+, r14
