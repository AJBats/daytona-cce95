/* FUN_06030564: CCE's 06030564-060305D3
 * Nothing in the program leads here. */
    .global FUN_06030564
FUN_06030564:
    sts.l pr, @-r15
    mov.l .L_car_2_colours_060305CC, r4
    mov.l .L_pool_060305C4, r3
    jsr @r3
    nop
    mov #0x0, r2
    mov.l .L_DAT_06053688_060305D0, r3
    mov.l r2, @r3
    mov.l .L_DAT_06053680_060305B8, r1
    mov #0x1, r3
    mov.l .L_DAT_06053690_060305BC, r0
    mov.l r2, @r1
    lds.l @r15+, pr
    rts
    mov.l r3, @r0
    .2byte 0xFFFF
    .balign 4
.L_pool_06030584:
    .4byte 0x002852FC
.L_pool_06030588:
    .4byte 0x25E00000
.L_pool_0603058C:
    .4byte 0x25E60000
.L_draw_picture_06030590:
    .4byte draw_picture
.L_menu_state_06030594:
    .4byte menu_state
.L_pool_06030598:
    .4byte 0x0028523C
.L_pool_0603059C:
    .4byte 0x002850AA
.L_pool_060305A0:
    .4byte 0x00284FEA
.L_pool_060305A4:
    .4byte 0x0028517C
.L_DAT_0605367C_060305A8:
    .4byte DAT_0605367C
.L_DAT_0605368C_060305AC:
    .4byte DAT_0605368C
.L_DAT_060532F8_060305B0:
    .4byte DAT_060532F8
.L_set_cycled_colour_060305B4:
    .4byte set_cycled_colour
.L_DAT_06053680_060305B8:
    .4byte DAT_06053680
.L_DAT_06053690_060305BC:
    .4byte DAT_06053690
.L_car_1_colours_060305C0:
    .4byte car_1_colours
.L_pool_060305C4:
    .4byte main_add_vblank_routine
.L_DAT_06053684_060305C8:
    .4byte DAT_06053684
.L_car_2_colours_060305CC:
    .4byte car_2_colours
.L_DAT_06053688_060305D0:
    .4byte DAT_06053688
