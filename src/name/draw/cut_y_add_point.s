/* cut_y_add_point: CCE's 06035210-06035237
 * Adds the point where an edge crosses the line r3 down to the cut polygon, and whether it is
 * outside left or right. */
    .global cut_y_add_point
cut_y_add_point:
    sts.l pr, @-r15
    mov.l @(0, r10), r1
    bsr cut_y_point
    mov.l @(8, r10), r2
    mov.l r3, @(0, r11)
    mov #0x0, r0
    shlr16 r3
    exts.w r3, r3
    cmp/ge r3, r8
    bt/s .L_06035228
    neg r8, r1
    add #0x8, r0
.L_06035228:
    cmp/ge r1, r3
    bt .L_0603522E
    add #0x4, r0
.L_0603522E:
    mov.b r0, @(4, r11)
    add #0x8, r11
    lds.l @r15+, pr
    rts
    nop
