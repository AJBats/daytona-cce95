/* unused_triangle_as_quad: CCE's 0602F8A8-0602F9CF
 * r1 to r4 = a triangle's corners as the four a VDP1 command needs, with one doubled by the
 * triangle's kind. */
    .global unused_triangle_as_quad
unused_triangle_as_quad:
    and #0xE, r0
    mov r0, r1
    mova DAT_0602F8DC, r0
    mov.w @(r0, r1), r0
    braf r0
    mov.l @(0, r10), r1
.L_base_0602F8B4:
.L_0602F8B4:
    mov.l @(0, r11), r2
    mov.l @(0, r12), r3
    rts
    mov.l @(0, r13), r4
.L_0602F8BC:
    mov r1, r2
    mov.l @(0, r11), r3
    rts
    mov.l @(0, r12), r4
.L_0602F8C4:
    mov.l @(0, r11), r2
    mov r2, r3
    rts
    mov.l @(0, r12), r4
.L_0602F8CC:
    mov.l @(0, r11), r2
    mov.l @(0, r12), r3
    rts
    mov r3, r4
.L_0602F8D4:
    mov.l @(0, r11), r2
    mov.l @(0, r12), r3
    rts
    mov r1, r4
    .balign 4
DAT_0602F8DC:
    .2byte .L_0602F8B4 - .L_base_0602F8B4
    .2byte .L_0602F8BC - .L_base_0602F8B4
    .2byte .L_0602F8C4 - .L_base_0602F8B4
    .2byte .L_0602F8CC - .L_base_0602F8B4
    .2byte .L_0602F8D4 - .L_base_0602F8B4
    .2byte 0x0009
.L_0602F8E8:
    mov.b @(7, r10), r0
    tst #0x4, r0
    bt .L_0602F97C
    mov.b @(7, r11), r0
    tst #0x4, r0
    bt .L_0602F988
    mov.b @(7, r12), r0
    tst #0x4, r0
    bt .L_0602F9A0
    mov.b @(7, r13), r0
    tst #0x4, r0
    bt .L_0602F9B8
    mov #0x0, r0
    exts.w r1, r5
    swap.w r1, r6
    exts.w r6, r6
    cmp/pl r5
    bt .L_0602F90E
    neg r5, r5
.L_0602F90E:
    cmp/pl r6
    bt .L_0602F914
    neg r6, r6
.L_0602F914:
    add r5, r6
    mov r6, r9
    exts.w r2, r5
    swap.w r2, r6
    exts.w r6, r6
    cmp/pl r5
    bt .L_0602F924
    neg r5, r5
.L_0602F924:
    cmp/pl r6
    bt .L_0602F92A
    neg r6, r6
.L_0602F92A:
    add r5, r6
    cmp/gt r9, r6
    bt .L_0602F934
    mov #0x1, r0
    mov r6, r9
.L_0602F934:
    exts.w r3, r5
    swap.w r3, r6
    exts.w r6, r6
    cmp/pl r5
    bt .L_0602F940
    neg r5, r5
.L_0602F940:
    cmp/pl r6
    bt .L_0602F946
    neg r6, r6
.L_0602F946:
    add r5, r6
    cmp/gt r9, r6
    bt .L_0602F950
    mov #0x2, r0
    mov r6, r9
.L_0602F950:
    exts.w r4, r5
    swap.w r4, r6
    exts.w r6, r6
    cmp/pl r5
    bt .L_0602F95C
    neg r5, r5
.L_0602F95C:
    cmp/pl r6
    bt .L_0602F962
    neg r6, r6
.L_0602F962:
    add r5, r6
    cmp/gt r6, r9
    bt .L_0602F96C
    mov #0x3, r0
    mov r6, r9
.L_0602F96C:
    tst r0, r0
    bt .L_0602F97C
    cmp/eq #0x1, r0
    bt .L_0602F988
    cmp/eq #0x2, r0
    bt .L_0602F9A0
    bra .L_0602F9B8
    nop
.L_0602F97C:
    mov.l r1, @(12, r7)
    mov.l r2, @(16, r7)
    mov.l r3, @(20, r7)
    rts
    mov.l r4, @(24, r7)
    nop
.L_0602F988:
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
.L_0602F9A0:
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
.L_0602F9B8:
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
