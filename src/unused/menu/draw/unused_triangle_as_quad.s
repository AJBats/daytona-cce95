/* unused_triangle_as_quad: CCE's 0603A2E8-0603A40F
 * r1 to r4 = a triangle's corners as the four a VDP1 command needs, with one doubled by the
 * triangle's kind. */
    .global unused_triangle_as_quad
unused_triangle_as_quad:
    and #0xE, r0
    mov r0, r1
    mova DAT_0603A31C, r0
    mov.w @(r0, r1), r0
    braf r0
    mov.l @(0, r10), r1
.L_base_0603A2F4:
.L_0603A2F4:
    mov.l @(0, r11), r2
    mov.l @(0, r12), r3
    rts
    mov.l @(0, r13), r4
.L_0603A2FC:
    mov r1, r2
    mov.l @(0, r11), r3
    rts
    mov.l @(0, r12), r4
.L_0603A304:
    mov.l @(0, r11), r2
    mov r2, r3
    rts
    mov.l @(0, r12), r4
.L_0603A30C:
    mov.l @(0, r11), r2
    mov.l @(0, r12), r3
    rts
    mov r3, r4
.L_0603A314:
    mov.l @(0, r11), r2
    mov.l @(0, r12), r3
    rts
    mov r1, r4
    .balign 4
DAT_0603A31C:
    .2byte .L_0603A2F4 - .L_base_0603A2F4
    .2byte .L_0603A2FC - .L_base_0603A2F4
    .2byte .L_0603A304 - .L_base_0603A2F4
    .2byte .L_0603A30C - .L_base_0603A2F4
    .2byte .L_0603A314 - .L_base_0603A2F4
    .2byte 0x0009
.L_0603A328:
    mov.b @(7, r10), r0
    tst #0x4, r0
    bt .L_0603A3BC
    mov.b @(7, r11), r0
    tst #0x4, r0
    bt .L_0603A3C8
    mov.b @(7, r12), r0
    tst #0x4, r0
    bt .L_0603A3E0
    mov.b @(7, r13), r0
    tst #0x4, r0
    bt .L_0603A3F8
    mov #0x0, r0
    exts.w r1, r5
    swap.w r1, r6
    exts.w r6, r6
    cmp/pl r5
    bt .L_0603A34E
    neg r5, r5
.L_0603A34E:
    cmp/pl r6
    bt .L_0603A354
    neg r6, r6
.L_0603A354:
    add r5, r6
    mov r6, r9
    exts.w r2, r5
    swap.w r2, r6
    exts.w r6, r6
    cmp/pl r5
    bt .L_0603A364
    neg r5, r5
.L_0603A364:
    cmp/pl r6
    bt .L_0603A36A
    neg r6, r6
.L_0603A36A:
    add r5, r6
    cmp/gt r9, r6
    bt .L_0603A374
    mov #0x1, r0
    mov r6, r9
.L_0603A374:
    exts.w r3, r5
    swap.w r3, r6
    exts.w r6, r6
    cmp/pl r5
    bt .L_0603A380
    neg r5, r5
.L_0603A380:
    cmp/pl r6
    bt .L_0603A386
    neg r6, r6
.L_0603A386:
    add r5, r6
    cmp/gt r9, r6
    bt .L_0603A390
    mov #0x2, r0
    mov r6, r9
.L_0603A390:
    exts.w r4, r5
    swap.w r4, r6
    exts.w r6, r6
    cmp/pl r5
    bt .L_0603A39C
    neg r5, r5
.L_0603A39C:
    cmp/pl r6
    bt .L_0603A3A2
    neg r6, r6
.L_0603A3A2:
    add r5, r6
    cmp/gt r6, r9
    bt .L_0603A3AC
    mov #0x3, r0
    mov r6, r9
.L_0603A3AC:
    tst r0, r0
    bt .L_0603A3BC
    cmp/eq #0x1, r0
    bt .L_0603A3C8
    cmp/eq #0x2, r0
    bt .L_0603A3E0
    bra .L_0603A3F8
    nop
.L_0603A3BC:
    mov.l r1, @(12, r7)
    mov.l r2, @(16, r7)
    mov.l r3, @(20, r7)
    rts
    mov.l r4, @(24, r7)
    nop
.L_0603A3C8:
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
.L_0603A3E0:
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
.L_0603A3F8:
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
