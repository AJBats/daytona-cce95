/* unused_cut_x_point: CCE's 0602F5EE-0602F62B
 * r3 = the point where the edge from r1 to r2 crosses the line r3 across. */
    .global unused_cut_x_point
unused_cut_x_point:
    cmp/ge r1, r2
    bt .L_0602F5F8
    mov r1, r4
    mov r2, r1
    mov r4, r2
.L_0602F5F8:
    exts.w r1, r4
    exts.w r2, r5
    sub r5, r4
    swap.w r1, r5
    exts.w r5, r5
    exts.w r3, r0
    sub r5, r0
    muls.w r0, r4
    mov #-0x1, r6
    shll8 r6
    swap.w r2, r0
    exts.w r0, r0
    sub r0, r5
    sts macl, r0
    mov.l r5, @(0, r6)
    mov.l r0, @(4, r6)
    shll16 r3
    exts.w r1, r4
    mov.l @(28, r6), r0
    add r4, r0
    extu.w r0, r0
    rts
    or r0, r3
.L_wpool_0602F626:
    .2byte 0x0140
.L_wpool_0602F628:
    .2byte 0x0180
    .2byte 0x0009
