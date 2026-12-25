/* fill_box: CCE's 06029BFA-06029C9B
 * fill_map_box for a box that may lie across the layer's two pages (columns 0-7F). */
    .global fill_box
fill_box:
    extu.b r6, r3
    mov.l r14, @-r15
    mov r5, r14
    mov.l r13, @-r15
    mov #0x40, r5
    mov.l r12, @-r15
    cmp/ge r5, r3
    mov.l r11, @-r15
    mov r4, r12
    mov.l r10, @-r15
    mov.l r9, @-r15
    sts.l pr, @-r15
    mov.l @(28, r15), r4
    mov.l @(32, r15), r13
    bt/s .L_06029C4C
    mov r7, r11
    mov r11, r7
    mov.l r13, @-r15
    mov r14, r5
    mov.l r4, @-r15
    bsr fill_map_box
    mov r12, r4
    bra .L_06029C8C
    add #0x8, r15
.L_wpool_06029C2A:
    .2byte 0x02BF
.L_wpool_06029C2C:
    .2byte 0x01BF
.L_wpool_06029C2E:
    .2byte 0x1000
.L_wpool_06029C30:
    .2byte 0x0080
    .2byte 0xFFFF
    .balign 4
.L_pool_06029C34:
    .4byte VDP2_WPSX0
.L_pool_06029C38:
    .4byte VDP2_WPSY0
.L_pool_06029C3C:
    .4byte VDP2_WPEX0
.L_pool_06029C40:
    .4byte VDP2_WPSX1
.L_pool_06029C44:
    .4byte VDP2_WPSY1
.L_pool_06029C48:
    .4byte VDP2_WPEX1
.L_06029C4C:
    mov.w .L_wpool_06029D90, r10
    extu.b r12, r3
    mov.w .L_wpool_06029D92, r9
    add r4, r10
    cmp/ge r5, r3
    bt/s .L_06029C7A
    add r6, r9
    mov r11, r7
    mov.l r13, @-r15
    mov #0x3F, r6
    mov.l r4, @-r15
    mov r14, r5
    bsr fill_map_box
    mov r12, r4
    mov.l r13, @-r15
    mov r11, r7
    mov.l r10, @-r15
    mov r9, r6
    mov r14, r5
    bsr fill_map_box
    mov #0x0, r4
    bra .L_06029C8C
    add #0x10, r15
.L_06029C7A:
    mov r11, r7
    mov.w .L_wpool_06029D92, r4
    mov r9, r6
    mov.l r13, @-r15
    mov r14, r5
    mov.l r10, @-r15
    bsr fill_map_box
    add r12, r4
    add #0x8, r15
.L_06029C8C:
    lds.l @r15+, pr
    mov.l @r15+, r9
    mov.l @r15+, r10
    mov.l @r15+, r11
    mov.l @r15+, r12
    mov.l @r15+, r13
    rts
    mov.l @r15+, r14
.L_wpool_06029D90:
    .2byte 0x2000
.L_wpool_06029D92:
    .2byte 0x00C0
