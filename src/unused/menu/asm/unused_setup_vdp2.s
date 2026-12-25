/* unused_setup_vdp2: CCE's 0603693C-06036AFF
 * The same code as the backup program's setup_vdp2.
 * Nothing in the program leads here. */
    .global unused_setup_vdp2
unused_setup_vdp2:
    mov.l r14, @-r15
    sts.l pr, @-r15
    mov.l .L_pool_06036A44, r3
    jsr @r3
    nop
    mov #0x0, r14
    mov.l .L_pool_06036A48, r4
    mov.l .L_pool_06036A4C, r2
    mov.l .L_pool_06036A50, r3
    mov.w r4, @r2
    mov.w r4, @r3
    mov #0xF, r3
    mov.l .L_pool_06036A54, r1
    mov.w r4, @r1
    mov.l .L_pool_06036A58, r2
    mov #0x1, r1
    mov.l .L_pool_06036A5C, r0
    mov.w r2, @r0
    mov.l .L_pool_06036A60, r2
    mov.w r3, @r2
    mov.w .L_wpool_06036A2A, r4
    mov.l .L_pool_06036A64, r3
    mov.l .L_pool_06036A68, r0
    mov.w r4, @r3
    mov.w r1, @r0
    add #0x1C, r3
    mov.w .L_wpool_06036A2C, r2
    mov.l .L_pool_06036A6C, r1
    mov.l .L_pool_06036A70, r0
    mov.w r2, @r1
    mov.w r14, @r3
    mov.w .L_wpool_06036A2E, r2
    mov.w .L_wpool_06036A30, r1
    mov.w r2, @r0
    mov.l .L_pool_06036A74, r2
    mov.w r1, @r2
    mov.l .L_pool_06036A78, r3
    mov.l .L_pool_06036A7C, r1
    mov.l .L_pool_06036A80, r0
    mov.w r3, @r1
    mov.l .L_pool_06036A84, r3
    mov.w r0, @r3
    mov.l .L_pool_06036A88, r2
    mov.l .L_pool_06036A8C, r0
    mov.l .L_pool_06036A90, r1
    mov.w r2, @r0
    mov.l .L_pool_06036A94, r2
    mov.w r1, @r2
    mov.w .L_wpool_06036A32, r3
    mov.l .L_pool_06036A98, r1
    mov.w .L_wpool_06036A34, r0
    mov.w r3, @r1
    mov.l .L_pool_06036A9C, r3
    mov.w r0, @r3
    mov.w .L_wpool_06036A36, r2
    mov #0x2F, r3
    mov.w .L_wpool_06036A3C, r7
    mov.l .L_pool_06036AA0, r0
    mov.w .L_wpool_06036A38, r1
    mov.w r2, @r0
    mov.l .L_pool_06036AA4, r2
    mov.w r1, @r2
    mov.l .L_pool_06036AA8, r1
    mov.w r3, @r1
    mov.l .L_pool_06036AAC, r0
    mov.w r4, @r0
    mov.w .L_wpool_06036A3A, r3
    mov.l .L_pool_06036AB0, r2
    mov.w r3, @r2
    mov r14, r5
    mov.l .L_set_window_06036AB4, r3
    mov.w .L_wpool_06036A3E, r6
    jsr @r3
    mov r14, r4
    mov.l .L_pool_06036AB8, r2
    mov.w r14, @r2
    mov.l .L_pool_06036ABC, r3
    mov.w r14, @r3
    mov.w .L_wpool_06036A40, r1
    add #0x3E, r3
    mov.l .L_pool_06036ACC, r5
    mov.l .L_pool_06036AC0, r0
    mov.w .L_wpool_06036A3C, r2
    mov.w r1, @r0
    mov.l .L_pool_06036AC4, r1
    mov.w r2, @r1
    mov.w r14, @r3
    mov.l .L_pool_06036AC8, r2
    mov.w .L_wpool_06036A2E, r1
    mov.w r14, @r2
    mov.l .L_pool_06036A70, r0
    mov.w r1, @r0
    mov.w .L_wpool_06036A30, r3
    mov.l .L_pool_06036A74, r1
    mov.l .L_pool_06036AD0, r4
    mov.w r3, @r1
    mov.l .L_set_nbg0_maps_06036AD4, r3
    jsr @r3
    nop
    mov.l .L_pool_06036AD8, r5
    mov.l .L_pool_06036ADC, r4
    mov.l .L_set_nbg1_maps_06036AE0, r2
    jsr @r2
    nop
    mov.l .L_pool_06036AE4, r5
    mov.l .L_pool_06036AE8, r4
    mov.l .L_set_nbg3_maps_06036AEC, r3
    jsr @r3
    nop
    mov.l .L_pool_06036AF0, r5
    mov.l .L_pool_06036AF4, r4
    mov.l .L_set_nbg2_maps_06036AF8, r2
    jsr @r2
    nop
    mov.l .L_pool_06036AFC, r3
    mov.w r14, @r3
    lds.l @r15+, pr
    rts
    mov.l @r15+, r14
.L_wpool_06036A2A:
    .2byte 0x0300
.L_wpool_06036A2C:
    .2byte 0x1010
.L_wpool_06036A2E:
    .2byte 0x0302
.L_wpool_06036A30:
    .2byte 0x0405
.L_wpool_06036A32:
    .2byte 0x7766
.L_wpool_06036A34:
    .2byte 0x4455
.L_wpool_06036A36:
    .2byte 0x7F55
.L_wpool_06036A38:
    .2byte 0x0123
.L_wpool_06036A3A:
    .2byte 0x0F03
.L_wpool_06036A3C:
    .2byte 0x01E0
.L_wpool_06036A3E:
    .2byte 0x02BF
.L_wpool_06036A40:
    .2byte 0x02C0
    .2byte 0xFFFF
    .balign 4
.L_pool_06036A44:
    .4byte main_init_vdp2
.L_pool_06036A48:
    .4byte 0x0000FF01
.L_pool_06036A4C:
    .4byte VDP2_COAR
.L_pool_06036A50:
    .4byte VDP2_COAG
.L_pool_06036A54:
    .4byte VDP2_COAB
.L_pool_06036A58:
    .4byte 0x000080C3
.L_pool_06036A5C:
    .4byte VDP2_TVMD
.L_pool_06036A60:
    .4byte VDP2_BGON
.L_pool_06036A64:
    .4byte VDP2_RAMCTL
.L_pool_06036A68:
    .4byte VDP2_SFCCMD
.L_pool_06036A6C:
    .4byte VDP2_CHCTLA
.L_pool_06036A70:
    .4byte VDP2_PRINA
.L_pool_06036A74:
    .4byte VDP2_PRINB
.L_pool_06036A78:
    .4byte 0x0000C004
.L_pool_06036A7C:
    .4byte VDP2_PNCN0
.L_pool_06036A80:
    .4byte 0x0000C008
.L_pool_06036A84:
    .4byte VDP2_PNCN1
.L_pool_06036A88:
    .4byte 0x0000C002
.L_pool_06036A8C:
    .4byte VDP2_PNCN2
.L_pool_06036A90:
    .4byte 0x0000C000
.L_pool_06036A94:
    .4byte VDP2_PNCN3
.L_pool_06036A98:
    .4byte VDP2_CYCA0L
.L_pool_06036A9C:
    .4byte VDP2_CYCA1L
.L_pool_06036AA0:
    .4byte VDP2_CYCB0L
.L_pool_06036AA4:
    .4byte VDP2_CYCB1L
.L_pool_06036AA8:
    .4byte VDP2_CCCTL
.L_pool_06036AAC:
    .4byte VDP2_WCTLA
.L_pool_06036AB0:
    .4byte VDP2_WCTLB
.L_set_window_06036AB4:
    .4byte set_window
.L_pool_06036AB8:
    .4byte VDP2_WPSX1
.L_pool_06036ABC:
    .4byte VDP2_WPSY1
.L_pool_06036AC0:
    .4byte VDP2_WPEX1
.L_pool_06036AC4:
    .4byte VDP2_WPEY1
.L_pool_06036AC8:
    .4byte VDP2_CCRNB
.L_pool_06036ACC:
    .4byte MAP_NBG0_RIGHT
.L_pool_06036AD0:
    .4byte MAP_NBG0
.L_set_nbg0_maps_06036AD4:
    .4byte set_nbg0_maps
.L_pool_06036AD8:
    .4byte MAP_NBG1_RIGHT
.L_pool_06036ADC:
    .4byte MAP_NBG1
.L_set_nbg1_maps_06036AE0:
    .4byte set_nbg1_maps
.L_pool_06036AE4:
    .4byte MAP_NBG3_RIGHT
.L_pool_06036AE8:
    .4byte MAP_NBG3
.L_set_nbg3_maps_06036AEC:
    .4byte set_nbg3_maps
.L_pool_06036AF0:
    .4byte MAP_NBG2_RIGHT
.L_pool_06036AF4:
    .4byte MAP_NBG2
.L_set_nbg2_maps_06036AF8:
    .4byte set_nbg2_maps
.L_pool_06036AFC:
    .4byte BACK_COLOUR
