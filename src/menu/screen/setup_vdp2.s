/* setup_vdp2: CCE's 06028590-06028657
 * Sets the VDP2 registers for the menu's four layers: maps at 25E64000 (NBG0), 25E6C000 (NBG1),
 * 25E60000 (NBG2) and 25E68000 (NBG3). */
    .global setup_vdp2
setup_vdp2:
    sts.l pr, @-r15
    mov #0xF, r6
    mov.w .L_wpool_06028666, r2
    mov #0x0, r4
    mov.l .L_pool_060286A8, r5
    mov.l .L_pool_0602867C, r3
    mov.l .L_pool_06028680, r1
    mov.w r3, @r1
    mov.l .L_pool_06028684, r3
    mov #0x1, r1
    mov.l .L_pool_06028688, r0
    mov.w r6, @r3
    mov.w r2, @r0
    mov.l .L_pool_0602868C, r2
    mov.w .L_wpool_06028668, r3
    mov.w r1, @r2
    mov.l .L_pool_06028690, r1
    mov.w r3, @r1
    mov.l .L_pool_06028694, r3
    mov.w r4, @r3
    mov.l .L_pool_06028698, r2
    add #0xA, r3
    mov.l .L_pool_0602869C, r0
    mov.w r2, @r0
    mov.l .L_pool_060286A0, r1
    mov.l .L_pool_060286A4, r2
    mov.w r1, @r2
    mov.w r5, @r3
    mov.l .L_pool_060286AC, r1
    mov.w r5, @r1
    mov.w .L_wpool_0602866A, r2
    mov.l .L_pool_060286B0, r0
    mov.w .L_wpool_0602866C, r3
    mov.w r2, @r0
    mov.l .L_pool_060286B4, r2
    mov.w r3, @r2
    mov.w .L_wpool_0602866E, r1
    mov.l .L_pool_060286B8, r3
    mov.w .L_wpool_06028670, r0
    mov.w r1, @r3
    mov.l .L_pool_060286BC, r1
    mov.w r0, @r1
    mov.l .L_pool_060286C0, r2
    mov.w r6, @r2
    mov.l .L_pool_060286C4, r3
    mov.w r4, @r3
    mov.l .L_pool_060286C8, r1
    mov.w r4, @r1
    mov.l .L_pool_060286CC, r5
    mov.l .L_pool_060286D0, r4
    mov.l .L_set_nbg0_maps_060286D4, r2
    jsr @r2
    nop
    mov.l .L_pool_060286D8, r5
    mov.l .L_pool_060286DC, r4
    mov.l .L_set_nbg1_maps_060286E0, r3
    jsr @r3
    nop
    mov.l .L_clear_layers_060286E4, r2
    jsr @r2
    nop
    mov.l .L_pool_060286E8, r3
    mov.b @r3, r0
    cmp/eq #0x1, r0
    bt .L_06028616
    bsr load_title_pictures
    nop
.L_06028616:
    mov.l .L_pool_060286EC, r5
    mov.l .L_pool_060286F0, r4
    mov.l .L_set_nbg2_maps_060286F4, r3
    jsr @r3
    nop
    mov.l .L_pool_060286F8, r5
    mov.l .L_pool_060286FC, r4
    mov.l .L_set_nbg3_maps_06028700, r2
    jsr @r2
    nop
    mov #0x0, r5
    mov.l .L_set_window_06028704, r3
    mov.w .L_wpool_06028672, r7
    mov.w .L_wpool_06028674, r6
    jsr @r3
    mov r5, r4
    mov #0x0, r5
    mov.l .L_set_nbg0_scroll_06028708, r2
    jsr @r2
    mov r5, r4
    mov #0x0, r5
    mov.l .L_set_nbg1_scroll_y_0602870C, r3
    jsr @r3
    mov r5, r4
    mov #0x0, r5
    mov.l .L_set_nbg2_scroll_06028710, r2
    jsr @r2
    mov r5, r4
    mov #0x0, r5
    mov.l .L_set_nbg3_scroll_06028714, r3
    mov r5, r4
    jmp @r3
    lds.l @r15+, pr
