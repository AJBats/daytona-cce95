/* unused_clear_box_256: CCE's 0602CA5A-0602CAEF
 * clear_box for a 256-colour layer. */
    .global unused_clear_box_256
unused_clear_box_256:
    extu.b r6, r3
    mov.l r14, @-r15
    mov r5, r14
    mov.l r13, @-r15
    mov #0x40, r5
    mov.l r12, @-r15
    cmp/ge r5, r3
    mov.l r11, @-r15
    mov r4, r11
    mov.l r10, @-r15
    mov.l r9, @-r15
    mov.l r8, @-r15
    sts.l pr, @-r15
    mov.l @(32, r15), r4
    mov.l @(36, r15), r12
    mov.l @(40, r15), r13
    bt/s .L_0602CA90
    mov r7, r10
    mov r10, r7
    mov.l r13, @-r15
    mov r14, r5
    mov.l r12, @-r15
    mov.l r4, @-r15
    bsr unused_clear_map_box_256
    mov r11, r4
    bra .L_0602CAD6
    add #0xC, r15
.L_0602CA90:
    mov.w .L_wpool_0602CAE8, r9
    extu.b r11, r3
    mov.w .L_wpool_0602CAEA, r8
    add r4, r9
    cmp/ge r5, r3
    bt/s .L_0602CAC2
    add r6, r8
    mov r10, r7
    mov.l r13, @-r15
    mov #0x3F, r6
    mov.l r12, @-r15
    mov r14, r5
    mov.l r4, @-r15
    bsr unused_clear_map_box_256
    mov r11, r4
    mov r10, r7
    mov.l r13, @-r15
    mov r8, r6
    mov.l r12, @-r15
    mov r14, r5
    mov.l r9, @-r15
    bsr unused_clear_map_box_256
    mov #0x0, r4
    bra .L_0602CAD6
    add #0x18, r15
.L_0602CAC2:
    mov r10, r7
    mov.w .L_wpool_0602CAEA, r4
    mov r8, r6
    mov.l r13, @-r15
    mov r14, r5
    mov.l r12, @-r15
    mov.l r9, @-r15
    bsr unused_clear_map_box_256
    add r11, r4
    add #0xC, r15
.L_0602CAD6:
    lds.l @r15+, pr
    mov.l @r15+, r8
    mov.l @r15+, r9
    mov.l @r15+, r10
    mov.l @r15+, r11
    mov.l @r15+, r12
    mov.l @r15+, r13
    rts
    mov.l @r15+, r14
.L_wpool_0602CAE8:
    .2byte 0x2000
.L_wpool_0602CAEA:
    .2byte 0x00C0
.L_wpool_0602CAEC:
    .2byte 0x0FFF
.L_wpool_0602CAEE:
    .2byte 0x0080
