/* unused_command_first_corner_2: CCE's 06034D28-06034E27
 * command_first_corner over again, one piece of code that nothing calls. */
    .global unused_command_first_corner_2
unused_command_first_corner_2:
    mov.b @(7, r10), r0
    tst #0x4, r0
    bt .L_06034DC2
    mov.b @(7, r11), r0
    tst #0x4, r0
    bt .L_06034DC8
    mov.b @(7, r12), r0
    tst #0x4, r0
    bt .L_06034DE8
    mov.b @(7, r13), r0
    tst #0x4, r0
    bt .L_06034E08
    mov.l @(12, r7), r1
    mov #0x0, r0
    exts.w r1, r3
    swap.w r1, r1
    exts.w r1, r1
    cmp/pl r1
    bt .L_06034D50
    neg r1, r1
.L_06034D50:
    cmp/pl r3
    bt .L_06034D56
    neg r3, r3
.L_06034D56:
    add r1, r3
    mov.l @(16, r7), r1
    exts.w r1, r2
    swap.w r1, r1
    exts.w r1, r1
    cmp/pl r1
    bt .L_06034D66
    neg r1, r1
.L_06034D66:
    cmp/pl r2
    bt .L_06034D6C
    neg r2, r2
.L_06034D6C:
    add r1, r2
    cmp/gt r3, r2
    bt .L_06034D76
    mov #0x1, r0
    mov r2, r3
.L_06034D76:
    mov.l @(20, r7), r1
    exts.w r1, r2
    swap.w r1, r1
    exts.w r1, r1
    cmp/pl r1
    bt .L_06034D84
    neg r1, r1
.L_06034D84:
    cmp/pl r2
    bt .L_06034D8A
    neg r2, r2
.L_06034D8A:
    add r1, r2
    cmp/gt r3, r2
    bt .L_06034D94
    mov #0x2, r0
    mov r2, r3
.L_06034D94:
    mov.l @(24, r7), r1
    exts.w r1, r2
    swap.w r1, r1
    exts.w r1, r1
    cmp/pl r1
    bt .L_06034DA2
    neg r1, r1
.L_06034DA2:
    cmp/pl r2
    bt .L_06034DA8
    neg r2, r2
.L_06034DA8:
    add r1, r2
    cmp/gt r3, r2
    bt .L_06034DB2
    mov #0x3, r0
    mov r2, r3
.L_06034DB2:
    tst r0, r0
    bt .L_06034DC2
    cmp/eq #0x1, r0
    bt .L_06034DC8
    cmp/eq #0x2, r0
    bt .L_06034DE8
    bra .L_06034E08
    nop
.L_06034DC2:
    rts
    nop
    nop
.L_06034DC8:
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
.L_06034DE8:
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
.L_06034E08:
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
