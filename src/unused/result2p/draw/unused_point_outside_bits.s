/* unused_point_outside_bits: CCE's 0602BF58-0602BF7F
 * Adds to r9 which sides of a box a point is outside of: 8 right, 4 left, 2 below, 1 above. r1 and
 * r2 are half the box's width and height. */
    .global unused_point_outside_bits
unused_point_outside_bits:
    mov.w @(0, r4), r0
    cmp/ge r0, r1
    bt/s .L_0602BF62
    neg r1, r3
    add #0x8, r9
.L_0602BF62:
    cmp/ge r3, r0
    bt/s .L_0602BF6A
    mov.w @(2, r4), r0
    add #0x4, r9
.L_0602BF6A:
    cmp/ge r0, r2
    bt/s .L_0602BF72
    neg r2, r3
    add #0x2, r9
.L_0602BF72:
    cmp/ge r3, r0
    bt .L_0602BF7A
    rts
    add #0x1, r9
.L_0602BF7A:
    rts
    nop
    nop
