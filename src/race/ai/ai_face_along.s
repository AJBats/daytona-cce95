/* ai_face_along: CCE's 0603F6F8-0603F75B
 * Points a computer's car along (r4, r5). */
    .global ai_face_along
ai_face_along:
    sts.l pr, @-r15
    tst r4, r4
    bf .L_0603F706
    tst r5, r5
    bt .L_0603F70E
    neg r11, r11
    bt .L_0603F70E
.L_0603F706:
    mov.l .L_atan2_0603F758, r0
    jsr @r0
    nop
    neg r0, r11
.L_0603F70E:
    extu.w r11, r0
    lds.l @r15+, pr
    rts
    mov.w r0, @(14, r14)
.L_wpool_0603F716:
    .2byte 0x00AC
.L_wpool_0603F718:
    .2byte 0x0054
.L_wpool_0603F71A:
    .2byte 0x0000
    .balign 4
.L_pool_0603F71C:
    .4byte main_run_on_slave
.L_pool_0603F720:
    .4byte 0x00000800
.L_ai_place_in_lane_0603F724:
    .4byte ai_place_in_lane
.L_pool_0603F728:
    .4byte 0x0000025E
.L_pool_0603F72C:
    .4byte 0x00000100
.L_pool_0603F730:
    .4byte 0xFFFFFFB8
.L_matrix_identity_0603F734:
    .4byte matrix_identity
.L_matrix_translate_by_0603F738:
    .4byte matrix_translate_by
.L_matrix_rotate_y_0603F73C:
    .4byte matrix_rotate_y
.L_matrix_rotate_x_0603F740:
    .4byte matrix_rotate_x
.L_matrix_rotate_z_0603F744:
    .4byte matrix_rotate_z
.L_pool_0603F748:
    .4byte 0x0001CCCC
.L_transform_point_0603F74C:
    .4byte transform_point
.L_unit_vector_0603F750:
    .4byte unit_vector
.L_pool_0603F754:
    .4byte 0x00004000
.L_atan2_0603F758:
    .4byte atan2
