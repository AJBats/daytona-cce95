/* unused_command_first_corner: CCE's 0602C04C-0602C14B
 * Turns a VDP1 command's corners round so that it starts from one on the screen, or the one nearest
 * the middle. */
    .global unused_command_first_corner
unused_command_first_corner:
    mov.b @(7, r10), r0
    tst #0x4, r0
    bt .L_0602C0E6
    mov.b @(7, r11), r0
    tst #0x4, r0
    bt .L_0602C0EC
    mov.b @(7, r12), r0
    tst #0x4, r0
    bt .L_0602C10C
    mov.b @(7, r13), r0
    tst #0x4, r0
    bt .L_0602C12C
    mov.l @(12, r7), r1
    mov #0x0, r0
    exts.w r1, r3
    swap.w r1, r1
    exts.w r1, r1
    cmp/pl r1
    bt .L_0602C074
    neg r1, r1
.L_0602C074:
    cmp/pl r3
    bt .L_0602C07A
    neg r3, r3
.L_0602C07A:
    add r1, r3
    mov.l @(16, r7), r1
    exts.w r1, r2
    swap.w r1, r1
    exts.w r1, r1
    cmp/pl r1
    bt .L_0602C08A
    neg r1, r1
.L_0602C08A:
    cmp/pl r2
    bt .L_0602C090
    neg r2, r2
.L_0602C090:
    add r1, r2
    cmp/gt r3, r2
    bt .L_0602C09A
    mov #0x1, r0
    mov r2, r3
.L_0602C09A:
    mov.l @(20, r7), r1
    exts.w r1, r2
    swap.w r1, r1
    exts.w r1, r1
    cmp/pl r1
    bt .L_0602C0A8
    neg r1, r1
.L_0602C0A8:
    cmp/pl r2
    bt .L_0602C0AE
    neg r2, r2
.L_0602C0AE:
    add r1, r2
    cmp/gt r3, r2
    bt .L_0602C0B8
    mov #0x2, r0
    mov r2, r3
.L_0602C0B8:
    mov.l @(24, r7), r1
    exts.w r1, r2
    swap.w r1, r1
    exts.w r1, r1
    cmp/pl r1
    bt .L_0602C0C6
    neg r1, r1
.L_0602C0C6:
    cmp/pl r2
    bt .L_0602C0CC
    neg r2, r2
.L_0602C0CC:
    add r1, r2
    cmp/gt r3, r2
    bt .L_0602C0D6
    mov #0x3, r0
    mov r2, r3
.L_0602C0D6:
    tst r0, r0
    bt .L_0602C0E6
    cmp/eq #0x1, r0
    bt .L_0602C0EC
    cmp/eq #0x2, r0
    bt .L_0602C10C
    bra .L_0602C12C
    nop
.L_0602C0E6:
    rts
    nop
    nop
.L_0602C0EC:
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
.L_0602C10C:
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
.L_0602C12C:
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
