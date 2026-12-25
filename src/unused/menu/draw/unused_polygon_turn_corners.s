/* unused_polygon_turn_corners: CCE's 06039C5C-06039D73
 * Turns a polygon's corners round, before it is cut, so that it starts from one on the screen or
 * the one nearest the middle, and flips its texture to match. */
    .global unused_polygon_turn_corners
unused_polygon_turn_corners:
    mov.b @(7, r10), r0
    tst #0x4, r0
    bt .L_06039CFC
    mov.b @(7, r11), r0
    tst #0x4, r0
    bt .L_06039D00
    mov.b @(7, r12), r0
    tst #0x4, r0
    bt .L_06039D28
    mov r4, r0
    cmp/eq #0x3, r0
    bt .L_06039C7A
    mov.b @(7, r13), r0
    tst #0x4, r0
    bt .L_06039D4C
.L_06039C7A:
    mov.l @(0, r10), r1
    mov #0x0, r0
    exts.w r1, r3
    swap.w r1, r1
    exts.w r1, r1
    cmp/pl r1
    bt .L_06039C8A
    neg r1, r1
.L_06039C8A:
    cmp/pl r3
    bt .L_06039C90
    neg r3, r3
.L_06039C90:
    add r1, r3
    mov.l @(0, r11), r1
    exts.w r1, r2
    swap.w r1, r1
    exts.w r1, r1
    cmp/pl r1
    bt .L_06039CA0
    neg r1, r1
.L_06039CA0:
    cmp/pl r2
    bt .L_06039CA6
    neg r2, r2
.L_06039CA6:
    add r1, r2
    cmp/gt r3, r2
    bt .L_06039CB0
    mov #0x1, r0
    mov r2, r3
.L_06039CB0:
    mov.l @(0, r12), r1
    exts.w r1, r2
    swap.w r1, r1
    exts.w r1, r1
    cmp/pl r1
    bt .L_06039CBE
    neg r1, r1
.L_06039CBE:
    cmp/pl r2
    bt .L_06039CC4
    neg r2, r2
.L_06039CC4:
    add r1, r2
    cmp/gt r3, r2
    bt .L_06039CCE
    mov #0x2, r0
    mov r2, r3
.L_06039CCE:
    mov.l @(0, r13), r1
    exts.w r1, r2
    swap.w r1, r1
    exts.w r1, r1
    cmp/pl r1
    bt .L_06039CDC
    neg r1, r1
.L_06039CDC:
    cmp/pl r2
    bt .L_06039CE2
    neg r2, r2
.L_06039CE2:
    add r1, r2
    cmp/gt r3, r2
    bt .L_06039CEC
    mov #0x3, r0
    mov r2, r3
.L_06039CEC:
    tst r0, r0
    bt .L_06039CFC
    cmp/eq #0x1, r0
    bt .L_06039D00
    cmp/eq #0x2, r0
    bt .L_06039D28
    bra .L_06039D4C
    nop
.L_06039CFC:
    rts
    nop
.L_06039D00:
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
.L_06039D28:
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
.L_06039D4C:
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
