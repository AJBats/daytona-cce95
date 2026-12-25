/* set_layer_priorities: CCE's 06028658-0602871F
 * Writes the layers' priorities (PRINA, PRINB). */
    .global set_layer_priorities
set_layer_priorities:
    mov.w .L_wpool_06028676, r3
    mov.l .L_pool_06028718, r2
    mov.w .L_wpool_06028678, r1
    mov.w r3, @r2
    mov.l .L_pool_0602871C, r0
    rts
    mov.w r1, @r0
.L_wpool_06028666:
    .2byte 0x0300
.L_wpool_06028668:
    .2byte 0x1010
.L_wpool_0602866A:
    .2byte 0x7766
.L_wpool_0602866C:
    .2byte 0x4455
.L_wpool_0602866E:
    .2byte 0x7F55
.L_wpool_06028670:
    .2byte 0x0123
.L_wpool_06028672:
    .2byte 0x01E0
.L_wpool_06028674:
    .2byte 0x02C0
.L_wpool_06028676:
    .2byte 0x0302
.L_wpool_06028678:
    .2byte 0x0405
    .2byte 0xFFFF
    .balign 4
.L_pool_0602867C:
    .4byte 0x000080C3
.L_pool_06028680:
    .4byte VDP2_TVMD
.L_pool_06028684:
    .4byte VDP2_BGON
.L_pool_06028688:
    .4byte VDP2_RAMCTL
.L_pool_0602868C:
    .4byte VDP2_SFCCMD
.L_pool_06028690:
    .4byte VDP2_CHCTLA
.L_pool_06028694:
    .4byte VDP2_CHCTLB
.L_pool_06028698:
    .4byte 0x0000C004
.L_pool_0602869C:
    .4byte VDP2_PNCN0
.L_pool_060286A0:
    .4byte 0x0000C008
.L_pool_060286A4:
    .4byte VDP2_PNCN1
.L_pool_060286A8:
    .4byte 0x0000C000
.L_pool_060286AC:
    .4byte VDP2_PNCN3
.L_pool_060286B0:
    .4byte VDP2_CYCA0L
.L_pool_060286B4:
    .4byte VDP2_CYCA1L
.L_pool_060286B8:
    .4byte VDP2_CYCB0L
.L_pool_060286BC:
    .4byte VDP2_CYCB1L
.L_pool_060286C0:
    .4byte VDP2_CCCTL
.L_pool_060286C4:
    .4byte VDP2_CCRNA
.L_pool_060286C8:
    .4byte BACK_COLOUR
.L_pool_060286CC:
    .4byte MAP_NBG0_RIGHT
.L_pool_060286D0:
    .4byte MAP_NBG0
.L_set_nbg0_maps_060286D4:
    .4byte set_nbg0_maps
.L_pool_060286D8:
    .4byte MAP_NBG1_RIGHT
.L_pool_060286DC:
    .4byte MAP_NBG1
.L_set_nbg1_maps_060286E0:
    .4byte set_nbg1_maps
.L_clear_layers_060286E4:
    .4byte clear_layers
.L_pool_060286E8:
    .4byte SHARED_CAME_FROM
.L_pool_060286EC:
    .4byte MAP_NBG2_RIGHT
.L_pool_060286F0:
    .4byte MAP_NBG2
.L_set_nbg2_maps_060286F4:
    .4byte set_nbg2_maps
.L_pool_060286F8:
    .4byte MAP_NBG3_RIGHT
.L_pool_060286FC:
    .4byte MAP_NBG3
.L_set_nbg3_maps_06028700:
    .4byte set_nbg3_maps
.L_set_window_06028704:
    .4byte set_window
.L_set_nbg0_scroll_06028708:
    .4byte set_nbg0_scroll
.L_set_nbg1_scroll_y_0602870C:
    .4byte set_nbg1_scroll_y
.L_set_nbg2_scroll_06028710:
    .4byte set_nbg2_scroll
.L_set_nbg3_scroll_06028714:
    .4byte set_nbg3_scroll
.L_pool_06028718:
    .4byte VDP2_PRINA
.L_pool_0602871C:
    .4byte VDP2_PRINB
