/* unused_matrix_rotate_z: CCE's 06037E92-06037EF3
 * Turns the matrix at r4 about the z axis. Nothing here calls it. */
    .global unused_matrix_rotate_z
unused_matrix_rotate_z:
    mov r0, r5
.L_06037E94:
    mov.l .L_pool_06037EEC, r0
    add #0x8, r5
    and r0, r5
    tst r5, r5
    bt .L_06037DFC
    mov.l .L_DAT_0603B020_06037EF0, r0
    shlr2 r5
    add r5, r0
    mov.w @r0+, r5
    mov.w @r0+, r6
    shll2 r5
    shll2 r6
.L_06037EAC:
    neg r5, r0
    mov.l r6, @-r15
    mov.l r5, @-r15
    mov.l r0, @-r15
    mov.l r6, @-r15
    mov #0x3, r3
.L_06037EB8:
    clrmac
    mov r4, r5
    mov r15, r6
    mac.l @r6+, @r5+
    mac.l @r6+, @r5+
    add #-0x8, r5
    sts mach, r0
    sts macl, r1
    clrmac
    mac.l @r6+, @r5+
    xtrct r0, r1
    mov.l r1, @(0, r4)
    mac.l @r6+, @r5+
    sts mach, r0
    sts macl, r2
    xtrct r0, r2
    mov.l r2, @(4, r4)
    dt r3
    bf/s .L_06037EB8
    add #0x10, r4
    add #0x10, r15
    rts
    add #-0x30, r4
    .byte 0x00, 0x00, 0x28, 0xBE, 0x60, 0xDC
    .balign 4
.L_pool_06037EEC:
    .4byte 0x0000FFF0
.L_DAT_0603B020_06037EF0:
    .4byte DAT_0603B020
