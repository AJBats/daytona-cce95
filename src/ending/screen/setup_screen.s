/* setup_screen: CCE's 06028184-0602831F
 * Sets the VDP2 up: four layers of cells, their maps and priorities, and the window. */
    .global setup_screen
setup_screen:
    mov.l r14, @-r15
    sts.l pr, @-r15
    mov.l .L_pool_0602827C, r3
    jsr @r3
    nop
    mov #0x0, r14
    mov.l .L_pool_06028280, r4
    mov.l .L_pool_06028284, r2
    mov.l .L_pool_06028288, r3
    mov.w r4, @r2
    mov.w r4, @r3
    mov #0xF, r3
    mov.l .L_pool_0602828C, r1
    mov.w r4, @r1
    mov.l .L_pool_06028290, r2
    mov #0x1, r1
    mov.l .L_pool_06028294, r0
    mov.w r2, @r0
    mov.l .L_pool_06028298, r2
    mov.w r3, @r2
    mov.w .L_wpool_06028266, r4
    add #0x8, r2
    mov.l .L_pool_0602829C, r3
    mov.w r4, @r3
    mov.l .L_pool_060282A0, r0
    add #0x1C, r3
    mov.w r1, @r0
    mov.w r14, @r2
    mov.w r14, @r3
    mov.w .L_wpool_06028268, r1
    mov.l .L_pool_060282A4, r0
    mov.w r1, @r0
    mov.w .L_wpool_0602826A, r2
    mov.l .L_pool_060282A8, r1
    mov.l .L_pool_060282AC, r3
    mov.w r2, @r1
    mov.l .L_pool_060282B0, r2
    mov.w r3, @r2
    mov.l .L_pool_060282B4, r0
    mov.l .L_pool_060282B8, r3
    mov.l .L_pool_060282BC, r1
    mov.w r0, @r3
    mov.l .L_pool_060282C0, r0
    mov.w r1, @r0
    mov.l .L_pool_060282C4, r2
    mov.l .L_pool_060282C8, r1
    mov.w .L_wpool_0602826C, r3
    mov.w r2, @r1
    mov.l .L_pool_060282CC, r2
    mov.w r3, @r2
    mov.w .L_wpool_0602826E, r0
    mov.l .L_pool_060282D0, r3
    mov.w .L_wpool_06028270, r1
    mov.w r0, @r3
    mov.l .L_pool_060282D4, r0
    mov #0x2F, r3
    mov.w .L_wpool_06028276, r7
    mov.w r1, @r0
    mov.w .L_wpool_06028272, r2
    mov.l .L_pool_060282D8, r1
    mov.l .L_pool_060282E0, r0
    mov.w r2, @r1
    mov.l .L_pool_060282DC, r2
    mov.w r3, @r2
    mov.w r4, @r0
    mov.w .L_wpool_06028274, r3
    mov.l .L_pool_060282E4, r1
    mov.w r3, @r1
    mov.w .L_wpool_06028278, r6
    mov r14, r5
    bsr set_window
    mov r14, r4
    mov.l .L_pool_060282E8, r2
    mov.w r14, @r2
    mov.l .L_pool_060282EC, r3
    mov.w r14, @r3
    mov.w .L_wpool_0602827A, r1
    add #0x3E, r3
    mov.l .L_pool_060282FC, r5
    mov.l .L_pool_060282F0, r0
    mov.w .L_wpool_06028276, r2
    mov.w r1, @r0
    mov.l .L_pool_060282F4, r1
    mov.w r2, @r1
    mov.w r14, @r3
    mov.l .L_pool_060282F8, r2
    mov.w .L_wpool_06028268, r1
    mov.w r14, @r2
    mov.l .L_pool_060282A4, r0
    mov.w r1, @r0
    mov.w .L_wpool_0602826A, r3
    mov.l .L_pool_060282A8, r1
    mov.l .L_pool_06028300, r4
    mov.w r3, @r1
    bsr set_nbg0_maps
    nop
    mov.l .L_pool_06028304, r5
    mov.l .L_pool_06028308, r4
    bsr set_nbg1_maps
    nop
    mov.l .L_pool_0602830C, r5
    mov.l .L_pool_06028310, r4
    bsr set_nbg3_maps
    nop
    mov.l .L_pool_06028314, r5
    mov.l .L_pool_06028318, r4
    bsr set_nbg2_maps
    nop
    mov.l .L_pool_0602831C, r3
    mov.w r14, @r3
    lds.l @r15+, pr
    rts
    mov.l @r15+, r14
.L_wpool_06028266:
    .2byte 0x0300
.L_wpool_06028268:
    .2byte 0x0302
.L_wpool_0602826A:
    .2byte 0x0405
.L_wpool_0602826C:
    .2byte 0x7766
.L_wpool_0602826E:
    .2byte 0x4455
.L_wpool_06028270:
    .2byte 0x7F55
.L_wpool_06028272:
    .2byte 0x0123
.L_wpool_06028274:
    .2byte 0x0F03
.L_wpool_06028276:
    .2byte 0x01E0
.L_wpool_06028278:
    .2byte 0x02BF
.L_wpool_0602827A:
    .2byte 0x02C0
    .balign 4
.L_pool_0602827C:
    .4byte main_init_vdp2
.L_pool_06028280:
    .4byte 0x0000FF01
.L_pool_06028284:
    .4byte VDP2_COAR
.L_pool_06028288:
    .4byte VDP2_COAG
.L_pool_0602828C:
    .4byte VDP2_COAB
.L_pool_06028290:
    .4byte 0x000080C3
.L_pool_06028294:
    .4byte VDP2_TVMD
.L_pool_06028298:
    .4byte VDP2_BGON
.L_pool_0602829C:
    .4byte VDP2_RAMCTL
.L_pool_060282A0:
    .4byte VDP2_SFCCMD
.L_pool_060282A4:
    .4byte VDP2_PRINA
.L_pool_060282A8:
    .4byte VDP2_PRINB
.L_pool_060282AC:
    .4byte 0x0000C024
.L_pool_060282B0:
    .4byte VDP2_PNCN0
.L_pool_060282B4:
    .4byte 0x0000C028
.L_pool_060282B8:
    .4byte VDP2_PNCN1
.L_pool_060282BC:
    .4byte 0x0000C002
.L_pool_060282C0:
    .4byte VDP2_PNCN2
.L_pool_060282C4:
    .4byte 0x0000C000
.L_pool_060282C8:
    .4byte VDP2_PNCN3
.L_pool_060282CC:
    .4byte VDP2_CYCA0L
.L_pool_060282D0:
    .4byte VDP2_CYCA1L
.L_pool_060282D4:
    .4byte VDP2_CYCB0L
.L_pool_060282D8:
    .4byte VDP2_CYCB1L
.L_pool_060282DC:
    .4byte VDP2_CCCTL
.L_pool_060282E0:
    .4byte VDP2_WCTLA
.L_pool_060282E4:
    .4byte VDP2_WCTLB
.L_pool_060282E8:
    .4byte VDP2_WPSX1
.L_pool_060282EC:
    .4byte VDP2_WPSY1
.L_pool_060282F0:
    .4byte VDP2_WPEX1
.L_pool_060282F4:
    .4byte VDP2_WPEY1
.L_pool_060282F8:
    .4byte VDP2_CCRNB
.L_pool_060282FC:
    .4byte MAP_NBG0_RIGHT
.L_pool_06028300:
    .4byte MAP_NBG0
.L_pool_06028304:
    .4byte MAP_NBG1_RIGHT
.L_pool_06028308:
    .4byte MAP_NBG1
.L_pool_0602830C:
    .4byte MAP_NBG3_RIGHT
.L_pool_06028310:
    .4byte MAP_NBG3
.L_pool_06028314:
    .4byte MAP_NBG2_RIGHT
.L_pool_06028318:
    .4byte MAP_NBG2
.L_pool_0602831C:
    .4byte BACK_COLOUR
