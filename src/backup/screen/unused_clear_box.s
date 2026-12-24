/* unused_clear_box: CCE's 0602B838-0602B8D3
 * clear_map_box for a box that may lie across the layer's two pages (columns 0-7F). */
    .global unused_clear_box
unused_clear_box:
    mov.l r14, @-r15
    extu.b r6, r3
    mov.l r13, @-r15
    mov r5, r14
    mov.l r12, @-r15
    mov #0x40, r5
    mov.l r11, @-r15
    mov r4, r12
    mov.l r10, @-r15
    cmp/ge r5, r3
    mov.l r9, @-r15
    sts.l pr, @-r15
    mov.l @(28, r15), r4
    mov.l @(32, r15), r13
    bt/s .L_0602B884
    mov r7, r11
    mov.l r13, @-r15
    mov r11, r7
    mov.l r4, @-r15
    mov r14, r5
    bsr unused_clear_map_box
    mov r12, r4
    bra .L_0602B8C4
    add #0x8, r15
.L_wpool_0602B868:
    .2byte 0x0300
.L_wpool_0602B86A:
    .2byte 0x1000
.L_wpool_0602B86C:
    .2byte 0x0080
    .2byte 0xFFFF
    .balign 4
.L_pool_0602B870:
    .4byte 0x25F800C0
.L_pool_0602B874:
    .4byte 0x25F800C2
.L_pool_0602B878:
    .4byte 0x25F800C4
.L_pool_0602B87C:
    .4byte 0x25F800D0
.L_pool_0602B880:
    .4byte 0x25F800D2
.L_0602B884:
    mov.w .L_wpool_0602B9C8, r10
    extu.b r12, r3
    mov.w .L_wpool_0602B9CA, r9
    add r4, r10
    cmp/ge r5, r3
    bt/s .L_0602B8B2
    add r6, r9
    mov r11, r7
    mov.l r13, @-r15
    mov #0x3F, r6
    mov.l r4, @-r15
    mov r14, r5
    bsr unused_clear_map_box
    mov r12, r4
    mov.l r13, @-r15
    mov r11, r7
    mov.l r10, @-r15
    mov r9, r6
    mov r14, r5
    bsr unused_clear_map_box
    mov #0x0, r4
    bra .L_0602B8C4
    add #0x10, r15
.L_0602B8B2:
    mov r11, r7
    mov.w .L_wpool_0602B9CA, r4
    mov r9, r6
    mov.l r13, @-r15
    mov r14, r5
    mov.l r10, @-r15
    bsr unused_clear_map_box
    add r12, r4
    add #0x8, r15
.L_0602B8C4:
    lds.l @r15+, pr
    mov.l @r15+, r9
    mov.l @r15+, r10
    mov.l @r15+, r11
    mov.l @r15+, r12
    mov.l @r15+, r13
    rts
    mov.l @r15+, r14
