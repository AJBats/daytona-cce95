/* setup_vdp2: CCE's 0602B3CC-0602B58F
 * Sets the VDP2 registers for the four layers: maps at 25E64000 (NBG0), 25E6C000 (NBG1, 256
 * colours), 25E60000 (NBG2) and 25E68000 (NBG3). */
    .global setup_vdp2
setup_vdp2:
    mov.l r14, @-r15
    sts.l pr, @-r15
    mov.l .L_pool_0602B4D4, r3
    jsr @r3
    nop
    mov #0x0, r14
    mov.l .L_pool_0602B4D8, r4
    mov.l .L_pool_0602B4DC, r2
    mov.l .L_pool_0602B4E0, r3
    mov.w r4, @r2
    mov.w r4, @r3
    mov #0xF, r3
    mov.l .L_pool_0602B4E4, r1
    mov.w r4, @r1
    mov.l .L_pool_0602B4E8, r2
    mov #0x1, r1
    mov.l .L_pool_0602B4EC, r0
    mov.w r2, @r0
    mov.l .L_pool_0602B4F0, r2
    mov.w r3, @r2
    mov.w .L_wpool_0602B4BA, r4
    mov.l .L_pool_0602B4F4, r3
    mov.l .L_pool_0602B4F8, r0
    mov.w r4, @r3
    mov.w r1, @r0
    add #0x1C, r3
    mov.w .L_wpool_0602B4BC, r2
    mov.l .L_pool_0602B4FC, r1
    mov.l .L_pool_0602B500, r0
    mov.w r2, @r1
    mov.w r14, @r3
    mov.w .L_wpool_0602B4BE, r2
    mov.w .L_wpool_0602B4C0, r1
    mov.w r2, @r0
    mov.l .L_pool_0602B504, r2
    mov.w r1, @r2
    mov.l .L_pool_0602B508, r3
    mov.l .L_pool_0602B50C, r1
    mov.l .L_pool_0602B510, r0
    mov.w r3, @r1
    mov.l .L_pool_0602B514, r3
    mov.w r0, @r3
    mov.l .L_pool_0602B518, r2
    mov.l .L_pool_0602B51C, r0
    mov.l .L_pool_0602B520, r1
    mov.w r2, @r0
    mov.l .L_pool_0602B524, r2
    mov.w r1, @r2
    mov.w .L_wpool_0602B4C2, r3
    mov.l .L_pool_0602B528, r1
    mov.w .L_wpool_0602B4C4, r0
    mov.w r3, @r1
    mov.l .L_pool_0602B52C, r3
    mov.w r0, @r3
    mov.w .L_wpool_0602B4C6, r2
    mov #0x2F, r3
    mov.w .L_wpool_0602B4CC, r7
    mov.l .L_pool_0602B530, r0
    mov.w .L_wpool_0602B4C8, r1
    mov.w r2, @r0
    mov.l .L_pool_0602B534, r2
    mov.w r1, @r2
    mov.l .L_pool_0602B538, r1
    mov.w r3, @r1
    mov.l .L_pool_0602B53C, r0
    mov.w r4, @r0
    mov.w .L_wpool_0602B4CA, r3
    mov.l .L_pool_0602B540, r2
    mov.w r3, @r2
    mov r14, r5
    mov.l .L_set_window_0602B544, r3
    mov.w .L_wpool_0602B4CE, r6
    jsr @r3
    mov r14, r4
    mov.l .L_pool_0602B548, r2
    mov.w r14, @r2
    mov.l .L_pool_0602B54C, r3
    mov.w r14, @r3
    mov.w .L_wpool_0602B4D0, r1
    add #0x3E, r3
    mov.l .L_pool_0602B55C, r5
    mov.l .L_pool_0602B550, r0
    mov.w .L_wpool_0602B4CC, r2
    mov.w r1, @r0
    mov.l .L_pool_0602B554, r1
    mov.w r2, @r1
    mov.w r14, @r3
    mov.l .L_pool_0602B558, r2
    mov.w .L_wpool_0602B4BE, r1
    mov.w r14, @r2
    mov.l .L_pool_0602B500, r0
    mov.w r1, @r0
    mov.w .L_wpool_0602B4C0, r3
    mov.l .L_pool_0602B504, r1
    mov.l .L_pool_0602B560, r4
    mov.w r3, @r1
    mov.l .L_set_nbg0_maps_0602B564, r3
    jsr @r3
    nop
    mov.l .L_pool_0602B568, r5
    mov.l .L_pool_0602B56C, r4
    mov.l .L_set_nbg1_maps_0602B570, r2
    jsr @r2
    nop
    mov.l .L_pool_0602B574, r5
    mov.l .L_pool_0602B578, r4
    mov.l .L_set_nbg3_maps_0602B57C, r3
    jsr @r3
    nop
    mov.l .L_pool_0602B580, r5
    mov.l .L_pool_0602B584, r4
    mov.l .L_set_nbg2_maps_0602B588, r2
    jsr @r2
    nop
    mov.l .L_pool_0602B58C, r3
    mov.w r14, @r3
    lds.l @r15+, pr
    rts
    mov.l @r15+, r14
.L_wpool_0602B4BA:
    .2byte 0x0300
.L_wpool_0602B4BC:
    .2byte 0x1010
.L_wpool_0602B4BE:
    .2byte 0x0302
.L_wpool_0602B4C0:
    .2byte 0x0405
.L_wpool_0602B4C2:
    .2byte 0x7766
.L_wpool_0602B4C4:
    .2byte 0x4455
.L_wpool_0602B4C6:
    .2byte 0x7F55
.L_wpool_0602B4C8:
    .2byte 0x0123
.L_wpool_0602B4CA:
    .2byte 0x0F03
.L_wpool_0602B4CC:
    .2byte 0x01E0
.L_wpool_0602B4CE:
    .2byte 0x02BF
.L_wpool_0602B4D0:
    .2byte 0x02C0
    .2byte 0xFFFF
    .balign 4
.L_pool_0602B4D4:
    .4byte main_init_vdp2
.L_pool_0602B4D8:
    .4byte 0x0000FF01
.L_pool_0602B4DC:
    .4byte VDP2_COAR
.L_pool_0602B4E0:
    .4byte VDP2_COAG
.L_pool_0602B4E4:
    .4byte VDP2_COAB
.L_pool_0602B4E8:
    .4byte 0x000080C3
.L_pool_0602B4EC:
    .4byte VDP2_TVMD
.L_pool_0602B4F0:
    .4byte VDP2_BGON
.L_pool_0602B4F4:
    .4byte VDP2_RAMCTL
.L_pool_0602B4F8:
    .4byte VDP2_SFCCMD
.L_pool_0602B4FC:
    .4byte VDP2_CHCTLA
.L_pool_0602B500:
    .4byte VDP2_PRINA
.L_pool_0602B504:
    .4byte VDP2_PRINB
.L_pool_0602B508:
    .4byte 0x0000C004
.L_pool_0602B50C:
    .4byte VDP2_PNCN0
.L_pool_0602B510:
    .4byte 0x0000C008
.L_pool_0602B514:
    .4byte VDP2_PNCN1
.L_pool_0602B518:
    .4byte 0x0000C002
.L_pool_0602B51C:
    .4byte VDP2_PNCN2
.L_pool_0602B520:
    .4byte 0x0000C000
.L_pool_0602B524:
    .4byte VDP2_PNCN3
.L_pool_0602B528:
    .4byte VDP2_CYCA0L
.L_pool_0602B52C:
    .4byte VDP2_CYCA1L
.L_pool_0602B530:
    .4byte VDP2_CYCB0L
.L_pool_0602B534:
    .4byte VDP2_CYCB1L
.L_pool_0602B538:
    .4byte VDP2_CCCTL
.L_pool_0602B53C:
    .4byte VDP2_WCTLA
.L_pool_0602B540:
    .4byte VDP2_WCTLB
.L_set_window_0602B544:
    .4byte set_window
.L_pool_0602B548:
    .4byte VDP2_WPSX1
.L_pool_0602B54C:
    .4byte VDP2_WPSY1
.L_pool_0602B550:
    .4byte VDP2_WPEX1
.L_pool_0602B554:
    .4byte VDP2_WPEY1
.L_pool_0602B558:
    .4byte VDP2_CCRNB
.L_pool_0602B55C:
    .4byte MAP_NBG0_RIGHT
.L_pool_0602B560:
    .4byte MAP_NBG0
.L_set_nbg0_maps_0602B564:
    .4byte set_nbg0_maps
.L_pool_0602B568:
    .4byte MAP_NBG1_RIGHT
.L_pool_0602B56C:
    .4byte MAP_NBG1
.L_set_nbg1_maps_0602B570:
    .4byte set_nbg1_maps
.L_pool_0602B574:
    .4byte MAP_NBG3_RIGHT
.L_pool_0602B578:
    .4byte MAP_NBG3
.L_set_nbg3_maps_0602B57C:
    .4byte set_nbg3_maps
.L_pool_0602B580:
    .4byte MAP_NBG2_RIGHT
.L_pool_0602B584:
    .4byte MAP_NBG2
.L_set_nbg2_maps_0602B588:
    .4byte set_nbg2_maps
.L_pool_0602B58C:
    .4byte BACK_COLOUR
