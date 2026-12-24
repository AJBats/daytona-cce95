/* polygon_turn_corners: CCE's 06034FB4-060350CB
 * Turns a polygon's corners round, before it is cut, so that it starts from one on the screen or
 * the one nearest the middle, and flips its texture to match. */
    .global polygon_turn_corners
polygon_turn_corners:
    mov.b @(7, r10), r0
    tst #0x4, r0
    bt .L_06035054
    mov.b @(7, r11), r0
    tst #0x4, r0
    bt .L_06035058
    mov.b @(7, r12), r0
    tst #0x4, r0
    bt .L_06035080
    mov r4, r0
    cmp/eq #0x3, r0
    bt .L_06034FD2
    mov.b @(7, r13), r0
    tst #0x4, r0
    bt .L_060350A4
.L_06034FD2:
    mov.l @(0, r10), r1
    mov #0x0, r0
    exts.w r1, r3
    swap.w r1, r1
    exts.w r1, r1
    cmp/pl r1
    bt .L_06034FE2
    neg r1, r1
.L_06034FE2:
    cmp/pl r3
    bt .L_06034FE8
    neg r3, r3
.L_06034FE8:
    add r1, r3
    mov.l @(0, r11), r1
    exts.w r1, r2
    swap.w r1, r1
    exts.w r1, r1
    cmp/pl r1
    bt .L_06034FF8
    neg r1, r1
.L_06034FF8:
    cmp/pl r2
    bt .L_06034FFE
    neg r2, r2
.L_06034FFE:
    add r1, r2
    cmp/gt r3, r2
    bt .L_06035008
    mov #0x1, r0
    mov r2, r3
.L_06035008:
    mov.l @(0, r12), r1
    exts.w r1, r2
    swap.w r1, r1
    exts.w r1, r1
    cmp/pl r1
    bt .L_06035016
    neg r1, r1
.L_06035016:
    cmp/pl r2
    bt .L_0603501C
    neg r2, r2
.L_0603501C:
    add r1, r2
    cmp/gt r3, r2
    bt .L_06035026
    mov #0x2, r0
    mov r2, r3
.L_06035026:
    mov.l @(0, r13), r1
    exts.w r1, r2
    swap.w r1, r1
    exts.w r1, r1
    cmp/pl r1
    bt .L_06035034
    neg r1, r1
.L_06035034:
    cmp/pl r2
    bt .L_0603503A
    neg r2, r2
.L_0603503A:
    add r1, r2
    cmp/gt r3, r2
    bt .L_06035044
    mov #0x3, r0
    mov r2, r3
.L_06035044:
    tst r0, r0
    bt .L_06035054
    cmp/eq #0x1, r0
    bt .L_06035058
    cmp/eq #0x2, r0
    bt .L_06035080
    bra .L_060350A4
    nop
.L_06035054:
    rts
    nop
.L_06035058:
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
.L_06035080:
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
.L_060350A4:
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
