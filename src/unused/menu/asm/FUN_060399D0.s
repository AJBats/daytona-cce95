/* FUN_060399D0: CCE's 060399D0-06039ACF
 * Nothing in the program leads here. */
    .global FUN_060399D0
FUN_060399D0:
    mov.b @(7, r10), r0
    tst #0x4, r0
    bt .L_06039A6A
    mov.b @(7, r11), r0
    tst #0x4, r0
    bt .L_06039A70
    mov.b @(7, r12), r0
    tst #0x4, r0
    bt .L_06039A90
    mov.b @(7, r13), r0
    tst #0x4, r0
    bt .L_06039AB0
    mov.l @(12, r7), r1
    mov #0x0, r0
    exts.w r1, r3
    swap.w r1, r1
    exts.w r1, r1
    cmp/pl r1
    bt .L_060399F8
    neg r1, r1
.L_060399F8:
    cmp/pl r3
    bt .L_060399FE
    neg r3, r3
.L_060399FE:
    add r1, r3
    mov.l @(16, r7), r1
    exts.w r1, r2
    swap.w r1, r1
    exts.w r1, r1
    cmp/pl r1
    bt .L_06039A0E
    neg r1, r1
.L_06039A0E:
    cmp/pl r2
    bt .L_06039A14
    neg r2, r2
.L_06039A14:
    add r1, r2
    cmp/gt r3, r2
    bt .L_06039A1E
    mov #0x1, r0
    mov r2, r3
.L_06039A1E:
    mov.l @(20, r7), r1
    exts.w r1, r2
    swap.w r1, r1
    exts.w r1, r1
    cmp/pl r1
    bt .L_06039A2C
    neg r1, r1
.L_06039A2C:
    cmp/pl r2
    bt .L_06039A32
    neg r2, r2
.L_06039A32:
    add r1, r2
    cmp/gt r3, r2
    bt .L_06039A3C
    mov #0x2, r0
    mov r2, r3
.L_06039A3C:
    mov.l @(24, r7), r1
    exts.w r1, r2
    swap.w r1, r1
    exts.w r1, r1
    cmp/pl r1
    bt .L_06039A4A
    neg r1, r1
.L_06039A4A:
    cmp/pl r2
    bt .L_06039A50
    neg r2, r2
.L_06039A50:
    add r1, r2
    cmp/gt r3, r2
    bt .L_06039A5A
    mov #0x3, r0
    mov r2, r3
.L_06039A5A:
    tst r0, r0
    bt .L_06039A6A
    cmp/eq #0x1, r0
    bt .L_06039A70
    cmp/eq #0x2, r0
    bt .L_06039A90
    bra .L_06039AB0
    nop
.L_06039A6A:
    rts
    nop
    nop
.L_06039A70:
    mov.b @(1, r7), r0
    mov #0x10, r6
    mov.l @(12, r7), r1
    not r0, r5
    mov.l @(16, r7), r2
    and r6, r5
    mov.l @(20, r7), r3
    and #0xEF, r0
    mov.l @(24, r7), r4
    or r5, r0
    mov.l r2, @(12, r7)
    mov.l r1, @(16, r7)
    mov.l r4, @(20, r7)
    mov.l r3, @(24, r7)
    rts
    mov.b r0, @(1, r7)
.L_06039A90:
    mov.b @(1, r7), r0
    mov #0x30, r6
    mov.l @(12, r7), r1
    not r0, r5
    mov.l @(16, r7), r2
    and r6, r5
    mov.l @(20, r7), r3
    and #0xCF, r0
    mov.l @(24, r7), r4
    or r5, r0
    mov.l r3, @(12, r7)
    mov.l r4, @(16, r7)
    mov.l r1, @(20, r7)
    mov.l r2, @(24, r7)
    rts
    mov.b r0, @(1, r7)
.L_06039AB0:
    mov.b @(1, r7), r0
    mov #0x20, r6
    mov.l @(12, r7), r1
    not r0, r5
    mov.l @(16, r7), r2
    and r6, r5
    mov.l @(20, r7), r3
    and #0xDF, r0
    mov.l @(24, r7), r4
    or r5, r0
    mov.l r4, @(12, r7)
    mov.l r3, @(16, r7)
    mov.l r2, @(20, r7)
    mov.l r1, @(24, r7)
    rts
    mov.b r0, @(1, r7)
