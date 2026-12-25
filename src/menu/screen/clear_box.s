/* clear_box: CCE's 06028B80-06028C1B
 * clear_map_box for a box that may lie across the layer's two pages (columns 0-7F). */
    .global clear_box
clear_box:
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
    bt/s .L_06028BCC
    mov r7, r11
    mov.l r13, @-r15
    mov r11, r7
    mov.l r4, @-r15
    mov r14, r5
    bsr clear_map_box
    mov r12, r4
    bra .L_06028C0C
    add #0x8, r15
.L_wpool_06028BB0:
    .2byte 0x0300
.L_wpool_06028BB2:
    .2byte 0x1000
.L_wpool_06028BB4:
    .2byte 0x0080
    .2byte 0xFFFF
    .balign 4
.L_pool_06028BB8:
    .4byte VDP2_WPSX0
.L_pool_06028BBC:
    .4byte VDP2_WPSY0
.L_pool_06028BC0:
    .4byte VDP2_WPEX0
.L_pool_06028BC4:
    .4byte VDP2_WCTLA
.L_pool_06028BC8:
    .4byte VDP2_WCTLB
.L_06028BCC:
    mov.w .L_wpool_06028D10, r10
    extu.b r12, r3
    mov.w .L_wpool_06028D12, r9
    add r4, r10
    cmp/ge r5, r3
    bt/s .L_06028BFA
    add r6, r9
    mov r11, r7
    mov.l r13, @-r15
    mov #0x3F, r6
    mov.l r4, @-r15
    mov r14, r5
    bsr clear_map_box
    mov r12, r4
    mov.l r13, @-r15
    mov r11, r7
    mov.l r10, @-r15
    mov r9, r6
    mov r14, r5
    bsr clear_map_box
    mov #0x0, r4
    bra .L_06028C0C
    add #0x10, r15
.L_06028BFA:
    mov r11, r7
    mov.w .L_wpool_06028D12, r4
    mov r9, r6
    mov.l r13, @-r15
    mov r14, r5
    mov.l r10, @-r15
    bsr clear_map_box
    add r12, r4
    add #0x8, r15
.L_06028C0C:
    lds.l @r15+, pr
    mov.l @r15+, r9
    mov.l @r15+, r10
    mov.l @r15+, r11
    mov.l @r15+, r12
    mov.l @r15+, r13
    rts
    mov.l @r15+, r14
