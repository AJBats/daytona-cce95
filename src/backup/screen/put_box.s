/* put_box: CCE's 0602C032-0602C10D
 * put_map_box for a box that may lie across the layer's two pages. */
    .global put_box
put_box:
    mov #0x40, r0
    mov.l r14, @-r15
    mov.l r13, @-r15
    mov.l r12, @-r15
    mov r5, r13
    mov.l r11, @-r15
    mov #0x40, r12
    mov.l r10, @-r15
    mov.l r9, @-r15
    mov.l r8, @-r15
    sts.l pr, @-r15
    add #-0x14, r15
    mov.l r4, @(8, r15)
    mov.l r6, @r15
    mov.l r7, @(4, r15)
    mov.l @(52, r15), r5
    mov.l @(56, r15), r14
    mov.l @(60, r15), r8
    mov r14, r3
    mov.l @(r0, r15), r4
    mov #0x44, r0
    mov.l @(r0, r15), r9
    add r4, r3
    mov #0x48, r0
    cmp/hs r12, r3
    mov.l @(r0, r15), r10
    mov #0x4C, r0
    mov.l @(r0, r15), r11
    mov.l r3, @(12, r15)
    bt .L_0602C08A
    mov.l r11, @-r15
    mov.l r10, @-r15
    mov.l r9, @-r15
    mov.l r4, @-r15
    mov.l r8, @-r15
    mov.l r14, @-r15
    mov.l r5, @-r15
    mov.l @(32, r15), r7
    mov.l @(28, r15), r6
    mov.l @(36, r15), r4
    bsr put_map_box
    mov r13, r5
    bra .L_0602C0FA
    add #0x1C, r15
.L_0602C08A:
    cmp/hs r12, r14
    mov.w .L_wpool_0602C15A, r2
    add r5, r2
    mov.l r2, @(16, r15)
    bt .L_0602C0DC
    mov.l r11, @-r15
    mov r12, r0
    mov.l r10, @-r15
    sub r14, r0
    mov.l r9, @-r15
    mov.l r0, @-r15
    mov.l r8, @-r15
    mov.l r14, @-r15
    mov.l r5, @-r15
    mov.l @(32, r15), r7
    mov.l @(28, r15), r6
    mov.l @(36, r15), r4
    bsr put_map_box
    mov r13, r5
    mov.l r11, @-r15
    mov #0x44, r0
    mov.l r10, @-r15
    sub r14, r13
    mov.l r9, @-r15
    mov r13, r5
    mov.l @(52, r15), r3
    add #-0x40, r3
    mov.l r3, @-r15
    mov #0x0, r3
    mov.l r8, @-r15
    mov.l r3, @-r15
    mov.l @(r0, r15), r2
    mov #0x40, r0
    mov.l r2, @-r15
    mov.l @(60, r15), r7
    mov.l @(56, r15), r6
    mov.l @(r0, r15), r4
    bsr put_map_box
    add r12, r5
    bra .L_0602C0FA
    add #0x38, r15
.L_0602C0DC:
    mov.l r11, @-r15
    add #-0x40, r14
    mov.l r10, @-r15
    mov.l r9, @-r15
    mov.l r4, @-r15
    mov.l r8, @-r15
    mov.l r14, @-r15
    mov.l @(40, r15), r1
    mov.l r1, @-r15
    mov.l @(32, r15), r7
    mov.l @(28, r15), r6
    mov.l @(36, r15), r4
    bsr put_map_box
    mov r13, r5
    add #0x1C, r15
.L_0602C0FA:
    add #0x14, r15
    lds.l @r15+, pr
    mov.l @r15+, r8
    mov.l @r15+, r9
    mov.l @r15+, r10
    mov.l @r15+, r11
    mov.l @r15+, r12
    mov.l @r15+, r13
    rts
    mov.l @r15+, r14
