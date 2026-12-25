/* unused_cut_y_point: CCE's 0602F4A0-0602F4E3
 * r3 = the point where the edge from r1 to r2 crosses the line r3 down. */
    .global unused_cut_y_point
unused_cut_y_point:
    exts.w r1, r4
    exts.w r2, r5
    cmp/ge r4, r5
    bt .L_0602F4AE
    mov r1, r4
    mov r2, r1
    mov r4, r2
.L_0602F4AE:
    swap.w r1, r4
    exts.w r4, r4
    swap.w r2, r5
    exts.w r5, r5
    sub r5, r4
    exts.w r1, r5
    exts.w r3, r0
    sub r5, r0
    muls.w r0, r4
    mov #-0x1, r6
    shll8 r6
    exts.w r2, r0
    sub r0, r5
    sts macl, r0
    mov.l r5, @(0, r6)
    mov.l r0, @(4, r6)
    extu.w r3, r3
    swap.w r1, r4
    exts.w r4, r4
    mov.l @(28, r6), r0
    add r4, r0
    shll16 r0
    rts
    or r0, r3
.L_wpool_0602F4DE:
    .2byte 0x0100
.L_wpool_0602F4E0:
    .2byte 0x0140
    .2byte 0x0009
