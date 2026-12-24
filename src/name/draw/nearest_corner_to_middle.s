/* nearest_corner_to_middle: CCE's 06034E90-06034F05
 * r0 = which of a VDP1 command's four corners is nearest the middle of the screen, across plus
 * down. */
    .global nearest_corner_to_middle
nearest_corner_to_middle:
    mov.l @(12, r7), r1
    mov #0x0, r0
    exts.w r1, r3
    swap.w r1, r1
    exts.w r1, r1
    cmp/pl r1
    bt .L_06034EA0
    neg r1, r1
.L_06034EA0:
    cmp/pl r3
    bt .L_06034EA6
    neg r3, r3
.L_06034EA6:
    add r1, r3
    mov.l @(16, r7), r1
    exts.w r1, r2
    swap.w r1, r1
    exts.w r1, r1
    cmp/pl r1
    bt .L_06034EB6
    neg r1, r1
.L_06034EB6:
    cmp/pl r2
    bt .L_06034EBC
    neg r2, r2
.L_06034EBC:
    add r1, r2
    cmp/gt r3, r2
    bt .L_06034EC6
    mov #0x1, r0
    mov r2, r3
.L_06034EC6:
    mov.l @(20, r7), r1
    exts.w r1, r2
    swap.w r1, r1
    exts.w r1, r1
    cmp/pl r1
    bt .L_06034ED4
    neg r1, r1
.L_06034ED4:
    cmp/pl r2
    bt .L_06034EDA
    neg r2, r2
.L_06034EDA:
    add r1, r2
    cmp/gt r3, r2
    bt .L_06034EE4
    mov #0x2, r0
    mov r2, r3
.L_06034EE4:
    mov.l @(24, r7), r1
    exts.w r1, r2
    swap.w r1, r1
    exts.w r1, r1
    cmp/pl r1
    bt .L_06034EF2
    neg r1, r1
.L_06034EF2:
    cmp/pl r2
    bt .L_06034EF8
    neg r2, r2
.L_06034EF8:
    add r1, r2
    cmp/gt r3, r2
    bt .L_06034F02
    mov #0x3, r0
    mov r2, r3
.L_06034F02:
    rts
    nop
