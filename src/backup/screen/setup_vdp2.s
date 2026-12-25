/* setup_vdp2: CCE's 06029BE0-06029DA3
 * Sets the VDP2 registers for the four layers: maps at 25E64000 (NBG0), 25E6C000 (NBG1, 256
 * colours), 25E60000 (NBG2) and 25E68000 (NBG3). */
    .global setup_vdp2
setup_vdp2:
    mov.l r14, @-r15
    sts.l pr, @-r15
    mov.l .L_pool_06029CE8, r3
    jsr @r3
    nop
    mov #0x0, r14
    mov.l .L_pool_06029CEC, r4
    mov.l .L_pool_06029CF0, r2
    mov.l .L_pool_06029CF4, r3
    mov.w r4, @r2
    mov.w r4, @r3
    mov #0xF, r3
    mov.l .L_pool_06029CF8, r1
    mov.w r4, @r1
    mov.l .L_pool_06029CFC, r2
    mov #0x1, r1
    mov.l .L_pool_06029D00, r0
    mov.w r2, @r0
    mov.l .L_pool_06029D04, r2
    mov.w r3, @r2
    mov.w .L_wpool_06029CCE, r4
    mov.l .L_pool_06029D08, r3
    mov.l .L_pool_06029D0C, r0
    mov.w r4, @r3
    mov.w r1, @r0
    add #0x1C, r3
    mov.w .L_wpool_06029CD0, r2
    mov.l .L_pool_06029D10, r1
    mov.l .L_pool_06029D14, r0
    mov.w r2, @r1
    mov.w r14, @r3
    mov.w .L_wpool_06029CD2, r2
    mov.w .L_wpool_06029CD4, r1
    mov.w r2, @r0
    mov.l .L_pool_06029D18, r2
    mov.w r1, @r2
    mov.l .L_pool_06029D1C, r3
    mov.l .L_pool_06029D20, r1
    mov.l .L_pool_06029D24, r0
    mov.w r3, @r1
    mov.l .L_pool_06029D28, r3
    mov.w r0, @r3
    mov.l .L_pool_06029D2C, r2
    mov.l .L_pool_06029D30, r0
    mov.l .L_pool_06029D34, r1
    mov.w r2, @r0
    mov.l .L_pool_06029D38, r2
    mov.w r1, @r2
    mov.w .L_wpool_06029CD6, r3
    mov.l .L_pool_06029D3C, r1
    mov.w .L_wpool_06029CD8, r0
    mov.w r3, @r1
    mov.l .L_pool_06029D40, r3
    mov.w r0, @r3
    mov.w .L_wpool_06029CDA, r2
    mov #0x2F, r3
    mov.w .L_wpool_06029CE0, r7
    mov.l .L_pool_06029D44, r0
    mov.w .L_wpool_06029CDC, r1
    mov.w r2, @r0
    mov.l .L_pool_06029D48, r2
    mov.w r1, @r2
    mov.l .L_pool_06029D4C, r1
    mov.w r3, @r1
    mov.l .L_pool_06029D50, r0
    mov.w r4, @r0
    mov.w .L_wpool_06029CDE, r3
    mov.l .L_pool_06029D54, r2
    mov.w r3, @r2
    mov r14, r5
    mov.l .L_set_window_06029D58, r3
    mov.w .L_wpool_06029CE2, r6
    jsr @r3
    mov r14, r4
    mov.l .L_pool_06029D5C, r2
    mov.w r14, @r2
    mov.l .L_pool_06029D60, r3
    mov.w r14, @r3
    mov.w .L_wpool_06029CE4, r1
    add #0x3E, r3
    mov.l .L_pool_06029D70, r5
    mov.l .L_pool_06029D64, r0
    mov.w .L_wpool_06029CE0, r2
    mov.w r1, @r0
    mov.l .L_pool_06029D68, r1
    mov.w r2, @r1
    mov.w r14, @r3
    mov.l .L_pool_06029D6C, r2
    mov.w .L_wpool_06029CD2, r1
    mov.w r14, @r2
    mov.l .L_pool_06029D14, r0
    mov.w r1, @r0
    mov.w .L_wpool_06029CD4, r3
    mov.l .L_pool_06029D18, r1
    mov.l .L_pool_06029D74, r4
    mov.w r3, @r1
    mov.l .L_set_nbg0_maps_06029D78, r3
    jsr @r3
    nop
    mov.l .L_pool_06029D7C, r5
    mov.l .L_pool_06029D80, r4
    mov.l .L_set_nbg1_maps_06029D84, r2
    jsr @r2
    nop
    mov.l .L_pool_06029D88, r5
    mov.l .L_pool_06029D8C, r4
    mov.l .L_set_nbg3_maps_06029D90, r3
    jsr @r3
    nop
    mov.l .L_pool_06029D94, r5
    mov.l .L_pool_06029D98, r4
    mov.l .L_set_nbg2_maps_06029D9C, r2
    jsr @r2
    nop
    mov.l .L_pool_06029DA0, r3
    mov.w r14, @r3
    lds.l @r15+, pr
    rts
    mov.l @r15+, r14
.L_wpool_06029CCE:
    .2byte 0x0300
.L_wpool_06029CD0:
    .2byte 0x1010
.L_wpool_06029CD2:
    .2byte 0x0302
.L_wpool_06029CD4:
    .2byte 0x0405
.L_wpool_06029CD6:
    .2byte 0x7766
.L_wpool_06029CD8:
    .2byte 0x4455
.L_wpool_06029CDA:
    .2byte 0x7F55
.L_wpool_06029CDC:
    .2byte 0x0123
.L_wpool_06029CDE:
    .2byte 0x0F03
.L_wpool_06029CE0:
    .2byte 0x01E0
.L_wpool_06029CE2:
    .2byte 0x02BF
.L_wpool_06029CE4:
    .2byte 0x02C0
    .2byte 0xFFFF
    .balign 4
.L_pool_06029CE8:
    .4byte main_init_vdp2
.L_pool_06029CEC:
    .4byte 0x0000FF01
.L_pool_06029CF0:
    .4byte VDP2_COAR
.L_pool_06029CF4:
    .4byte VDP2_COAG
.L_pool_06029CF8:
    .4byte VDP2_COAB
.L_pool_06029CFC:
    .4byte 0x000080C3
.L_pool_06029D00:
    .4byte VDP2_TVMD
.L_pool_06029D04:
    .4byte VDP2_BGON
.L_pool_06029D08:
    .4byte VDP2_RAMCTL
.L_pool_06029D0C:
    .4byte VDP2_SFCCMD
.L_pool_06029D10:
    .4byte VDP2_CHCTLA
.L_pool_06029D14:
    .4byte VDP2_PRINA
.L_pool_06029D18:
    .4byte VDP2_PRINB
.L_pool_06029D1C:
    .4byte 0x0000C004
.L_pool_06029D20:
    .4byte VDP2_PNCN0
.L_pool_06029D24:
    .4byte 0x0000C008
.L_pool_06029D28:
    .4byte VDP2_PNCN1
.L_pool_06029D2C:
    .4byte 0x0000C002
.L_pool_06029D30:
    .4byte VDP2_PNCN2
.L_pool_06029D34:
    .4byte 0x0000C000
.L_pool_06029D38:
    .4byte VDP2_PNCN3
.L_pool_06029D3C:
    .4byte VDP2_CYCA0L
.L_pool_06029D40:
    .4byte VDP2_CYCA1L
.L_pool_06029D44:
    .4byte VDP2_CYCB0L
.L_pool_06029D48:
    .4byte VDP2_CYCB1L
.L_pool_06029D4C:
    .4byte VDP2_CCCTL
.L_pool_06029D50:
    .4byte VDP2_WCTLA
.L_pool_06029D54:
    .4byte VDP2_WCTLB
.L_set_window_06029D58:
    .4byte set_window
.L_pool_06029D5C:
    .4byte VDP2_WPSX1
.L_pool_06029D60:
    .4byte VDP2_WPSY1
.L_pool_06029D64:
    .4byte VDP2_WPEX1
.L_pool_06029D68:
    .4byte VDP2_WPEY1
.L_pool_06029D6C:
    .4byte VDP2_CCRNB
.L_pool_06029D70:
    .4byte MAP_NBG0_RIGHT
.L_pool_06029D74:
    .4byte MAP_NBG0
.L_set_nbg0_maps_06029D78:
    .4byte set_nbg0_maps
.L_pool_06029D7C:
    .4byte MAP_NBG1_RIGHT
.L_pool_06029D80:
    .4byte MAP_NBG1
.L_set_nbg1_maps_06029D84:
    .4byte set_nbg1_maps
.L_pool_06029D88:
    .4byte MAP_NBG3_RIGHT
.L_pool_06029D8C:
    .4byte MAP_NBG3
.L_set_nbg3_maps_06029D90:
    .4byte set_nbg3_maps
.L_pool_06029D94:
    .4byte MAP_NBG2_RIGHT
.L_pool_06029D98:
    .4byte MAP_NBG2
.L_set_nbg2_maps_06029D9C:
    .4byte set_nbg2_maps
.L_pool_06029DA0:
    .4byte BACK_COLOUR
