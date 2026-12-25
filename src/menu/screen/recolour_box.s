/* recolour_box: CCE's 0603066C-060306FB
 * recolour_map_box for a box that may lie across the layer's two pages. */
    .global recolour_box
recolour_box:
    mov.l r14, @-r15
    extu.b r6, r3
    mov.l r13, @-r15
    mov r4, r14
    mov.l r12, @-r15
    mov #0x40, r4
    mov.l r11, @-r15
    mov r5, r12
    sts.l pr, @-r15
    cmp/ge r4, r3
    bt/s .L_06030694
    mov r7, r13
    mov.l .L_pool_060306E8, r3
    mov r13, r7
    mov.l r3, @-r15
    mov r12, r5
    bsr recolour_map_box
    mov r14, r4
    bra .L_060306D0
    add #0x4, r15
.L_06030694:
    mov.w .L_wpool_060306E2, r11
    extu.b r14, r2
    cmp/ge r4, r2
    bt/s .L_060306BE
    add r6, r11
    mov r13, r7
    mov.l .L_pool_060306E8, r2
    mov #0x3F, r6
    mov.l r2, @-r15
    mov r12, r5
    bsr recolour_map_box
    mov r14, r4
    mov.l .L_pool_060306F8, r2
    mov r13, r7
    mov.l r2, @-r15
    mov r11, r6
    mov r12, r5
    bsr recolour_map_box
    mov #0x0, r4
    bra .L_060306D0
    add #0x8, r15
.L_060306BE:
    mov r13, r7
    mov.w .L_wpool_060306E2, r4
    mov r11, r6
    mov.l .L_pool_060306F8, r3
    mov r12, r5
    mov.l r3, @-r15
    bsr recolour_map_box
    add r14, r4
    add #0x4, r15
.L_060306D0:
    lds.l @r15+, pr
    mov.l @r15+, r11
    mov.l @r15+, r12
    mov.l @r15+, r13
    rts
    mov.l @r15+, r14
.L_wpool_060306DC:
    .2byte 0x0080
.L_wpool_060306DE:
    .2byte 0x0FFF
.L_wpool_060306E0:
    .2byte 0x0600
.L_wpool_060306E2:
    .2byte 0x00C0
    .balign 4
.L_pool_060306E4:
    .4byte CHARS_OTHER_CONSOLE
.L_pool_060306E8:
    .4byte MAP_NBG2
.L_pool_060306EC:
    .4byte LINKED_PANEL_MAP
.L_draw_picture_060306F0:
    .4byte draw_picture
.L_pool_060306F4:
    .4byte 0x00008000
.L_pool_060306F8:
    .4byte MAP_NBG2_RIGHT
