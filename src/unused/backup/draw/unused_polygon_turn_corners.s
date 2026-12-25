/* unused_polygon_turn_corners: CCE's 0602F21C-0602F333
 * Turns a polygon's corners round, before it is cut, so that it starts from one on the screen or
 * the one nearest the middle, and flips its texture to match. */
    .global unused_polygon_turn_corners
unused_polygon_turn_corners:
    mov.b @(7, r10), r0
    tst #0x4, r0
    bt .L_0602F2BC
    mov.b @(7, r11), r0
    tst #0x4, r0
    bt .L_0602F2C0
    mov.b @(7, r12), r0
    tst #0x4, r0
    bt .L_0602F2E8
    mov r4, r0
    cmp/eq #0x3, r0
    bt .L_0602F23A
    mov.b @(7, r13), r0
    tst #0x4, r0
    bt .L_0602F30C
.L_0602F23A:
    mov.l @(0, r10), r1
    mov #0x0, r0
    exts.w r1, r3
    swap.w r1, r1
    exts.w r1, r1
    cmp/pl r1
    bt .L_0602F24A
    neg r1, r1
.L_0602F24A:
    cmp/pl r3
    bt .L_0602F250
    neg r3, r3
.L_0602F250:
    add r1, r3
    mov.l @(0, r11), r1
    exts.w r1, r2
    swap.w r1, r1
    exts.w r1, r1
    cmp/pl r1
    bt .L_0602F260
    neg r1, r1
.L_0602F260:
    cmp/pl r2
    bt .L_0602F266
    neg r2, r2
.L_0602F266:
    add r1, r2
    cmp/gt r3, r2
    bt .L_0602F270
    mov #0x1, r0
    mov r2, r3
.L_0602F270:
    mov.l @(0, r12), r1
    exts.w r1, r2
    swap.w r1, r1
    exts.w r1, r1
    cmp/pl r1
    bt .L_0602F27E
    neg r1, r1
.L_0602F27E:
    cmp/pl r2
    bt .L_0602F284
    neg r2, r2
.L_0602F284:
    add r1, r2
    cmp/gt r3, r2
    bt .L_0602F28E
    mov #0x2, r0
    mov r2, r3
.L_0602F28E:
    mov.l @(0, r13), r1
    exts.w r1, r2
    swap.w r1, r1
    exts.w r1, r1
    cmp/pl r1
    bt .L_0602F29C
    neg r1, r1
.L_0602F29C:
    cmp/pl r2
    bt .L_0602F2A2
    neg r2, r2
.L_0602F2A2:
    add r1, r2
    cmp/gt r3, r2
    bt .L_0602F2AC
    mov #0x3, r0
    mov r2, r3
.L_0602F2AC:
    tst r0, r0
    bt .L_0602F2BC
    cmp/eq #0x1, r0
    bt .L_0602F2C0
    cmp/eq #0x2, r0
    bt .L_0602F2E8
    bra .L_0602F30C
    nop
.L_0602F2BC:
    rts
    nop
.L_0602F2C0:
    swap.b r9, r9
    swap.w r9, r9
    swap.b r9, r9
    swap.w r9, r9
    mov r10, r0
    mov r11, r1
    mov r12, r2
    mov r13, r3
    mov r1, r10
    mov r0, r11
    mov r3, r12
    mov r2, r13
    mov.b @(1, r7), r0
    mov #0x10, r2
    not r0, r1
    and r2, r1
    and #0xEF, r0
    or r1, r0
    rts
    mov.b r0, @(1, r7)
.L_0602F2E8:
    swap.w r9, r9
    mov r10, r0
    mov r11, r1
    mov r12, r2
    mov r13, r3
    mov r2, r10
    mov r3, r11
    mov r0, r12
    mov r1, r13
    mov.b @(1, r7), r0
    mov #0x30, r2
    not r0, r1
    and r2, r1
    and #0xCF, r0
    or r1, r0
    rts
    mov.b r0, @(1, r7)
    nop
.L_0602F30C:
    swap.b r9, r9
    swap.w r9, r9
    swap.b r9, r9
    mov r10, r0
    mov r11, r1
    mov r12, r2
    mov r13, r3
    mov r3, r10
    mov r2, r11
    mov r1, r12
    mov r0, r13
    mov.b @(1, r7), r0
    mov #0x20, r2
    not r0, r1
    and r2, r1
    and #0xDF, r0
    or r1, r0
    rts
    mov.b r0, @(1, r7)
    nop
