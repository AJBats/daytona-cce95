/* unused_nearest_corner_to_middle: CCE's 0602F0F8-0602F16D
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
    bt .L_0602F108
    neg r1, r1
.L_0602F108:
    cmp/pl r3
    bt .L_0602F10E
    neg r3, r3
.L_0602F10E:
    add r1, r3
    mov.l @(16, r7), r1
    exts.w r1, r2
    swap.w r1, r1
    exts.w r1, r1
    cmp/pl r1
    bt .L_0602F11E
    neg r1, r1
.L_0602F11E:
    cmp/pl r2
    bt .L_0602F124
    neg r2, r2
.L_0602F124:
    add r1, r2
    cmp/gt r3, r2
    bt .L_0602F12E
    mov #0x1, r0
    mov r2, r3
.L_0602F12E:
    mov.l @(20, r7), r1
    exts.w r1, r2
    swap.w r1, r1
    exts.w r1, r1
    cmp/pl r1
    bt .L_0602F13C
    neg r1, r1
.L_0602F13C:
    cmp/pl r2
    bt .L_0602F142
    neg r2, r2
.L_0602F142:
    add r1, r2
    cmp/gt r3, r2
    bt .L_0602F14C
    mov #0x2, r0
    mov r2, r3
.L_0602F14C:
    mov.l @(24, r7), r1
    exts.w r1, r2
    swap.w r1, r1
    exts.w r1, r1
    cmp/pl r1
    bt .L_0602F15A
    neg r1, r1
.L_0602F15A:
    cmp/pl r2
    bt .L_0602F160
    neg r2, r2
.L_0602F160:
    add r1, r2
    cmp/gt r3, r2
    bt .L_0602F16A
    mov #0x3, r0
    mov r2, r3
.L_0602F16A:
    rts
    nop
