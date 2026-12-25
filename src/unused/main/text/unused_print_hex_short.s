/* unused_print_hex_short: CCE's 060069A2-06006AE1
 * print_hex without its leading zeros. */
    .global unused_print_hex_short
unused_print_hex_short:
    mov #0x0, r6
    mov.l r14, @-r15
    mov r6, r7
    mov.l r13, @-r15
    mov #0x1C, r14
    mov.l r12, @-r15
    mov r6, r13
    mov.l r11, @-r15
    mov #0x9, r12
    mov.l .L_text_palette_06006B78, r6
    mov #0x1, r11
    mov.l r10, @-r15
    mov.l r9, @-r15
    sts.l pr, @-r15
    mov #0x8, r9
.L_060069C0:
    mov.l .L_shift_right_06006B7C, r3
    extu.b r14, r1
    jsr @r3
    mov r4, r0
    mov #0xF, r10
    and r0, r10
    extu.b r13, r0
    tst r0, r0
    bf .L_060069DE
    extu.b r10, r1
    tst r1, r1
    bf .L_060069DE
    extu.w r7, r0
    cmp/eq #0x7, r0
    bf .L_060069F6
.L_060069DE:
    extu.b r10, r2
    cmp/gt r12, r2
    bt/s .L_060069EA
    mov r11, r13
    bra .L_060069EC
    add #0x30, r10
.L_060069EA:
    add #0x37, r10
.L_060069EC:
    mov.w @r6, r2
    extu.b r10, r10
    add r2, r10
    bra .L_060069FC
    mov.w r10, @r5
.L_060069F6:
    mov.w @r6, r3
    add #0x20, r3
    mov.w r3, @r5
.L_060069FC:
    mov.l .L_shift_right_06006B7C, r3
    add #0x2, r5
    add #-0x4, r14
    add #0x1, r7
    extu.b r14, r1
    jsr @r3
    mov r4, r0
    mov #0xF, r10
    and r0, r10
    extu.b r13, r0
    tst r0, r0
    bf .L_06006A20
    extu.b r10, r1
    tst r1, r1
    bf .L_06006A20
    extu.w r7, r0
    cmp/eq #0x7, r0
    bf .L_06006A38
.L_06006A20:
    extu.b r10, r2
    cmp/gt r12, r2
    bt/s .L_06006A2C
    mov r11, r13
    bra .L_06006A2E
    add #0x30, r10
.L_06006A2C:
    add #0x37, r10
.L_06006A2E:
    extu.b r10, r10
    mov.w @r6, r2
    add r2, r10
    bra .L_06006A3E
    mov.w r10, @r5
.L_06006A38:
    mov.w @r6, r3
    add #0x20, r3
    mov.w r3, @r5
.L_06006A3E:
    add #0x2, r5
    mov.l .L_shift_right_06006B7C, r3
    add #-0x4, r14
    add #0x1, r7
    extu.b r14, r1
    jsr @r3
    mov r4, r0
    mov #0xF, r10
    and r0, r10
    extu.b r13, r0
    tst r0, r0
    bf .L_06006A62
    extu.b r10, r1
    tst r1, r1
    bf .L_06006A62
    extu.w r7, r0
    cmp/eq #0x7, r0
    bf .L_06006A7A
.L_06006A62:
    extu.b r10, r2
    cmp/gt r12, r2
    bt/s .L_06006A6E
    mov r11, r13
    bra .L_06006A70
    add #0x30, r10
.L_06006A6E:
    add #0x37, r10
.L_06006A70:
    mov.w @r6, r2
    extu.b r10, r10
    add r2, r10
    bra .L_06006A80
    mov.w r10, @r5
.L_06006A7A:
    mov.w @r6, r3
    add #0x20, r3
    mov.w r3, @r5
.L_06006A80:
    mov.l .L_shift_right_06006B7C, r3
    add #0x2, r5
    add #-0x4, r14
    add #0x1, r7
    extu.b r14, r1
    jsr @r3
    mov r4, r0
    mov #0xF, r10
    and r0, r10
    extu.b r13, r0
    tst r0, r0
    bf .L_06006AA4
    extu.b r10, r1
    tst r1, r1
    bf .L_06006AA4
    extu.w r7, r0
    cmp/eq #0x7, r0
    bf .L_06006ABC
.L_06006AA4:
    extu.b r10, r2
    cmp/gt r12, r2
    bt/s .L_06006AB0
    mov r11, r13
    bra .L_06006AB2
    add #0x30, r10
.L_06006AB0:
    add #0x37, r10
.L_06006AB2:
    extu.b r10, r10
    mov.w @r6, r2
    add r2, r10
    bra .L_06006AC2
    mov.w r10, @r5
.L_06006ABC:
    mov.w @r6, r3
    add #0x20, r3
    mov.w r3, @r5
.L_06006AC2:
    add #0x2, r5
    add #0x1, r7
    extu.w r7, r2
    cmp/ge r9, r2
    bt/s .L_06006AD2
    add #-0x4, r14
    bra .L_060069C0
    nop
.L_06006AD2:
    lds.l @r15+, pr
    mov.l @r15+, r9
    mov.l @r15+, r10
    mov.l @r15+, r11
    mov.l @r15+, r12
    mov.l @r15+, r13
    rts
    mov.l @r15+, r14
