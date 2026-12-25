/* unused_nearest_corner_to_middle: CCE's 06039B38-06039BAD
 * r0 = which of a VDP1 command's four corners is nearest the middle of the screen, across plus
 * down. */
    .global unused_nearest_corner_to_middle
unused_nearest_corner_to_middle:
    mov.l @(12, r7), r1
    mov #0x0, r0
    exts.w r1, r3
    swap.w r1, r1
    exts.w r1, r1
    cmp/pl r1
    bt .L_06039B48
    neg r1, r1
.L_06039B48:
    cmp/pl r3
    bt .L_06039B4E
    neg r3, r3
.L_06039B4E:
    add r1, r3
    mov.l @(16, r7), r1
    exts.w r1, r2
    swap.w r1, r1
    exts.w r1, r1
    cmp/pl r1
    bt .L_06039B5E
    neg r1, r1
.L_06039B5E:
    cmp/pl r2
    bt .L_06039B64
    neg r2, r2
.L_06039B64:
    add r1, r2
    cmp/gt r3, r2
    bt .L_06039B6E
    mov #0x1, r0
    mov r2, r3
.L_06039B6E:
    mov.l @(20, r7), r1
    exts.w r1, r2
    swap.w r1, r1
    exts.w r1, r1
    cmp/pl r1
    bt .L_06039B7C
    neg r1, r1
.L_06039B7C:
    cmp/pl r2
    bt .L_06039B82
    neg r2, r2
.L_06039B82:
    add r1, r2
    cmp/gt r3, r2
    bt .L_06039B8C
    mov #0x2, r0
    mov r2, r3
.L_06039B8C:
    mov.l @(24, r7), r1
    exts.w r1, r2
    swap.w r1, r1
    exts.w r1, r1
    cmp/pl r1
    bt .L_06039B9A
    neg r1, r1
.L_06039B9A:
    cmp/pl r2
    bt .L_06039BA0
    neg r2, r2
.L_06039BA0:
    add r1, r2
    cmp/gt r3, r2
    bt .L_06039BAA
    mov #0x3, r0
    mov r2, r3
.L_06039BAA:
    rts
    nop
