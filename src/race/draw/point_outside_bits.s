/* point_outside_bits: CCE's 06046B3C-06046B63
 * Adds to r9 which sides of a box a point is outside of: 8 right, 4 left, 2 below, 1 above. r1
 * and r2 are half the box's width and height. */
    .global point_outside_bits
point_outside_bits:
    mov.w @(0, r4), r0
    cmp/ge r0, r1
    bt/s .L_06046B46
    neg r1, r3
    add #0x8, r9
.L_06046B46:
    cmp/ge r3, r0
    bt/s .L_06046B4E
    mov.w @(2, r4), r0
    add #0x4, r9
.L_06046B4E:
    cmp/ge r0, r2
    bt/s .L_06046B56
    neg r2, r3
    add #0x2, r9
.L_06046B56:
    cmp/ge r3, r0
    bt .L_06046B5E
    rts
    add #0x1, r9
.L_06046B5E:
    rts
    nop
    nop
