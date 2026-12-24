/* unused_print_hex_byte: CCE's 06006C2E-06006CAF
 * Prints r4 as two hex digits. */
    .global unused_print_hex_byte
unused_print_hex_byte:
    mov #0x0, r6
    mov.l r14, @-r15
    mov r6, r7
    mov.l r13, @-r15
    mov #0x4, r14
    mov.l r12, @-r15
    mov r6, r13
    mov.l r11, @-r15
    mov #0x9, r11
    mov.l r10, @-r15
    mov #0x2, r10
    mov.l r9, @-r15
    mov #0x1, r9
    mov.l r8, @-r15
    sts.l pr, @-r15
    mov.l .L_text_palette_06006CAC, r8
.L_06006C4E:
    extu.b r4, r0
    mov.l .L_shift_right_signed_06006CA8, r3
    jsr @r3
    extu.b r14, r1
    mov #0xF, r6
    and r0, r6
    extu.b r13, r0
    tst r0, r0
    bf/s .L_06006C6E
    mov.w @r8, r12
    extu.b r6, r1
    tst r1, r1
    bf .L_06006C6E
    extu.w r7, r0
    cmp/eq #0x1, r0
    bf .L_06006C84
.L_06006C6E:
    extu.b r6, r2
    cmp/gt r11, r2
    bt/s .L_06006C7A
    mov r9, r13
    bra .L_06006C7C
    add #0x30, r6
.L_06006C7A:
    add #0x37, r6
.L_06006C7C:
    extu.b r6, r6
    add r12, r6
    bra .L_06006C88
    mov.w r6, @r5
.L_06006C84:
    add #0x20, r12
    mov.w r12, @r5
.L_06006C88:
    add #0x2, r5
    add #0x1, r7
    extu.w r7, r2
    cmp/ge r10, r2
    bf/s .L_06006C4E
    add #-0x4, r14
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
.L_shift_right_signed_06006CA8:
    .4byte shift_right_signed
.L_text_palette_06006CAC:
    .4byte text_palette
