/* unused_command_first_corner: CCE's 0602EF90-0602F08F
 * Turns a VDP1 command's corners round so that it starts from one on the screen, or the one nearest
 * the middle. */
    .global unused_command_first_corner
unused_command_first_corner:
    mov.b @(7, r10), r0
    tst #0x4, r0
    bt .L_0602F02A
    mov.b @(7, r11), r0
    tst #0x4, r0
    bt .L_0602F030
    mov.b @(7, r12), r0
    tst #0x4, r0
    bt .L_0602F050
    mov.b @(7, r13), r0
    tst #0x4, r0
    bt .L_0602F070
    mov.l @(12, r7), r1
    mov #0x0, r0
    exts.w r1, r3
    swap.w r1, r1
    exts.w r1, r1
    cmp/pl r1
    bt .L_0602EFB8
    neg r1, r1
.L_0602EFB8:
    cmp/pl r3
    bt .L_0602EFBE
    neg r3, r3
.L_0602EFBE:
    add r1, r3
    mov.l @(16, r7), r1
    exts.w r1, r2
    swap.w r1, r1
    exts.w r1, r1
    cmp/pl r1
    bt .L_0602EFCE
    neg r1, r1
.L_0602EFCE:
    cmp/pl r2
    bt .L_0602EFD4
    neg r2, r2
.L_0602EFD4:
    add r1, r2
    cmp/gt r3, r2
    bt .L_0602EFDE
    mov #0x1, r0
    mov r2, r3
.L_0602EFDE:
    mov.l @(20, r7), r1
    exts.w r1, r2
    swap.w r1, r1
    exts.w r1, r1
    cmp/pl r1
    bt .L_0602EFEC
    neg r1, r1
.L_0602EFEC:
    cmp/pl r2
    bt .L_0602EFF2
    neg r2, r2
.L_0602EFF2:
    add r1, r2
    cmp/gt r3, r2
    bt .L_0602EFFC
    mov #0x2, r0
    mov r2, r3
.L_0602EFFC:
    mov.l @(24, r7), r1
    exts.w r1, r2
    swap.w r1, r1
    exts.w r1, r1
    cmp/pl r1
    bt .L_0602F00A
    neg r1, r1
.L_0602F00A:
    cmp/pl r2
    bt .L_0602F010
    neg r2, r2
.L_0602F010:
    add r1, r2
    cmp/gt r3, r2
    bt .L_0602F01A
    mov #0x3, r0
    mov r2, r3
.L_0602F01A:
    tst r0, r0
    bt .L_0602F02A
    cmp/eq #0x1, r0
    bt .L_0602F030
    cmp/eq #0x2, r0
    bt .L_0602F050
    bra .L_0602F070
    nop
.L_0602F02A:
    rts
    nop
    nop
.L_0602F030:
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
.L_0602F050:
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
.L_0602F070:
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
