/* triangle_as_quad: CCE's 06035640-06035767
 * r1 to r4 = a triangle's corners as the four a VDP1 command needs, with one doubled by the
 * triangle's kind. */
    .global triangle_as_quad
triangle_as_quad:
    and #0xE, r0
    mov r0, r1
    mova DAT_06035674, r0
    mov.w @(r0, r1), r0
    braf r0
    mov.l @(0, r10), r1
.L_base_0603564C:
.L_0603564C:
    mov.l @(0, r11), r2
    mov.l @(0, r12), r3
    rts
    mov.l @(0, r13), r4
.L_06035654:
    mov r1, r2
    mov.l @(0, r11), r3
    rts
    mov.l @(0, r12), r4
.L_0603565C:
    mov.l @(0, r11), r2
    mov r2, r3
    rts
    mov.l @(0, r12), r4
.L_06035664:
    mov.l @(0, r11), r2
    mov.l @(0, r12), r3
    rts
    mov r3, r4
.L_0603566C:
    mov.l @(0, r11), r2
    mov.l @(0, r12), r3
    rts
    mov r1, r4
    .balign 4
DAT_06035674:
    .2byte .L_0603564C - .L_base_0603564C
    .2byte .L_06035654 - .L_base_0603564C
    .2byte .L_0603565C - .L_base_0603564C
    .2byte .L_06035664 - .L_base_0603564C
    .2byte .L_0603566C - .L_base_0603564C
    .2byte 0x0009
.L_06035680:
    mov.b @(7, r10), r0
    tst #0x4, r0
    bt .L_06035714
    mov.b @(7, r11), r0
    tst #0x4, r0
    bt .L_06035720
    mov.b @(7, r12), r0
    tst #0x4, r0
    bt .L_06035738
    mov.b @(7, r13), r0
    tst #0x4, r0
    bt .L_06035750
    mov #0x0, r0
    exts.w r1, r5
    swap.w r1, r6
    exts.w r6, r6
    cmp/pl r5
    bt .L_060356A6
    neg r5, r5
.L_060356A6:
    cmp/pl r6
    bt .L_060356AC
    neg r6, r6
.L_060356AC:
    add r5, r6
    mov r6, r9
    exts.w r2, r5
    swap.w r2, r6
    exts.w r6, r6
    cmp/pl r5
    bt .L_060356BC
    neg r5, r5
.L_060356BC:
    cmp/pl r6
    bt .L_060356C2
    neg r6, r6
.L_060356C2:
    add r5, r6
    cmp/gt r9, r6
    bt .L_060356CC
    mov #0x1, r0
    mov r6, r9
.L_060356CC:
    exts.w r3, r5
    swap.w r3, r6
    exts.w r6, r6
    cmp/pl r5
    bt .L_060356D8
    neg r5, r5
.L_060356D8:
    cmp/pl r6
    bt .L_060356DE
    neg r6, r6
.L_060356DE:
    add r5, r6
    cmp/gt r9, r6
    bt .L_060356E8
    mov #0x2, r0
    mov r6, r9
.L_060356E8:
    exts.w r4, r5
    swap.w r4, r6
    exts.w r6, r6
    cmp/pl r5
    bt .L_060356F4
    neg r5, r5
.L_060356F4:
    cmp/pl r6
    bt .L_060356FA
    neg r6, r6
.L_060356FA:
    add r5, r6
    cmp/gt r6, r9
    bt .L_06035704
    mov #0x3, r0
    mov r6, r9
.L_06035704:
    tst r0, r0
    bt .L_06035714
    cmp/eq #0x1, r0
    bt .L_06035720
    cmp/eq #0x2, r0
    bt .L_06035738
    bra .L_06035750
    nop
.L_06035714:
    mov.l r1, @(12, r7)
    mov.l r2, @(16, r7)
    mov.l r3, @(20, r7)
    rts
    mov.l r4, @(24, r7)
    nop
.L_06035720:
    mov.b @(1, r7), r0
    mov #0x10, r6
    mov.l r2, @(12, r7)
    not r0, r5
    mov.l r1, @(16, r7)
    and r6, r5
    mov.l r4, @(20, r7)
    and #0xEF, r0
    mov.l r3, @(24, r7)
    or r5, r0
    rts
    mov.b r0, @(1, r7)
.L_06035738:
    mov.b @(1, r7), r0
    mov #0x30, r6
    mov.l r3, @(12, r7)
    not r0, r5
    mov.l r4, @(16, r7)
    and r6, r5
    mov.l r1, @(20, r7)
    and #0xCF, r0
    mov.l r2, @(24, r7)
    or r5, r0
    rts
    mov.b r0, @(1, r7)
.L_06035750:
    mov.b @(1, r7), r0
    mov #0x20, r6
    mov.l r4, @(12, r7)
    not r0, r5
    mov.l r3, @(16, r7)
    and r6, r5
    mov.l r2, @(20, r7)
    and #0xDF, r0
    mov.l r1, @(24, r7)
    or r5, r0
    rts
    mov.b r0, @(1, r7)
