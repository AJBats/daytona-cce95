/* put_box_256: CCE's 0602D22E-0602D301
 * put_box for 256-colour characters. */
    .global put_box_256
put_box_256:
    mov r6, r3
    mov.l r14, @-r15
    mov #0x40, r2
    mov.l r13, @-r15
    mov r6, r13
    mov.l r12, @-r15
    mov r4, r12
    mov.l r11, @-r15
    mov.l r10, @-r15
    mov.l r9, @-r15
    mov.l r8, @-r15
    sts.l pr, @-r15
    add #-0x10, r15
    mov.l r5, @r15
    mov.l @(48, r15), r14
    mov.l @(52, r15), r9
    add r14, r3
    mov.l @(56, r15), r10
    cmp/hs r2, r3
    mov.l @(60, r15), r11
    mov.l r3, @(8, r15)
    bt/s .L_0602D27C
    mov r7, r8
    mov.l r11, @-r15
    mov r14, r7
    mov.l r10, @-r15
    mov #0x0, r6
    mov.l r9, @-r15
    mov r6, r5
    mov.l r14, @-r15
    mov.l r8, @-r15
    mov.l r13, @-r15
    mov.l @(24, r15), r2
    mov.l r2, @-r15
    bsr put_map_box_256
    mov r12, r4
    bra .L_0602D2EE
    add #0x1C, r15
.L_wpool_0602D27A:
    .2byte 0x2000
.L_0602D27C:
    mov.w .L_wpool_0602D3BC, r2
    mov #0x40, r3
    mov.l @r15, r1
    cmp/hs r3, r13
    add r2, r1
    mov.l r1, @(4, r15)
    bt .L_0602D2D0
    sub r13, r3
    mov.l r11, @-r15
    mov r14, r7
    mov.l r10, @-r15
    mov #0x0, r6
    mov.l r9, @-r15
    mov r6, r5
    mov.l r3, @(24, r15)
    mov.l r3, @-r15
    mov.l r8, @-r15
    mov.l r13, @-r15
    mov.l @(24, r15), r3
    mov.l r3, @-r15
    bsr put_map_box_256
    mov r12, r4
    mov.l r11, @-r15
    mov #0x0, r3
    mov.l r10, @-r15
    mov r14, r7
    mov.l r9, @-r15
    mov r3, r6
    mov.l @(48, r15), r2
    mov #0x44, r0
    add #-0x40, r2
    mov.l r2, @-r15
    mov.l r8, @-r15
    mov.l r3, @-r15
    mov.l @(56, r15), r2
    mov.l r2, @-r15
    mov.l @(r0, r15), r5
    shlr r5
    bsr put_map_box_256
    mov r12, r4
    bra .L_0602D2EE
    add #0x38, r15
.L_0602D2D0:
    mov.l r11, @-r15
    add #-0x40, r13
    mov.l r10, @-r15
    mov r14, r7
    mov.l r9, @-r15
    mov #0x0, r6
    mov.l r14, @-r15
    mov r6, r5
    mov.l r8, @-r15
    mov.l r13, @-r15
    mov.l @(28, r15), r2
    mov.l r2, @-r15
    bsr put_map_box_256
    mov r12, r4
    add #0x1C, r15
.L_0602D2EE:
    add #0x10, r15
    lds.l @r15+, pr
    mov.l @r15+, r8
    mov.l @r15+, r9
    mov.l @r15+, r10
    mov.l @r15+, r11
    mov.l @r15+, r12
    mov.l @r15+, r13
    rts
    mov.l @r15+, r14
