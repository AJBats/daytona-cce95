/* unused_nearest_corner_to_middle: CCE's 0602C1B4-0602C229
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
    bt .L_0602C1C4
    neg r1, r1
.L_0602C1C4:
    cmp/pl r3
    bt .L_0602C1CA
    neg r3, r3
.L_0602C1CA:
    add r1, r3
    mov.l @(16, r7), r1
    exts.w r1, r2
    swap.w r1, r1
    exts.w r1, r1
    cmp/pl r1
    bt .L_0602C1DA
    neg r1, r1
.L_0602C1DA:
    cmp/pl r2
    bt .L_0602C1E0
    neg r2, r2
.L_0602C1E0:
    add r1, r2
    cmp/gt r3, r2
    bt .L_0602C1EA
    mov #0x1, r0
    mov r2, r3
.L_0602C1EA:
    mov.l @(20, r7), r1
    exts.w r1, r2
    swap.w r1, r1
    exts.w r1, r1
    cmp/pl r1
    bt .L_0602C1F8
    neg r1, r1
.L_0602C1F8:
    cmp/pl r2
    bt .L_0602C1FE
    neg r2, r2
.L_0602C1FE:
    add r1, r2
    cmp/gt r3, r2
    bt .L_0602C208
    mov #0x2, r0
    mov r2, r3
.L_0602C208:
    mov.l @(24, r7), r1
    exts.w r1, r2
    swap.w r1, r1
    exts.w r1, r1
    cmp/pl r1
    bt .L_0602C216
    neg r1, r1
.L_0602C216:
    cmp/pl r2
    bt .L_0602C21C
    neg r2, r2
.L_0602C21C:
    add r1, r2
    cmp/gt r3, r2
    bt .L_0602C226
    mov #0x3, r0
    mov r2, r3
.L_0602C226:
    rts
    nop
