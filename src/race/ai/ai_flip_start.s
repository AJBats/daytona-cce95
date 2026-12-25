/* ai_flip_start: CCE's 0603F054-0603F0B3
 * Starts a computer's car's flip, one of four ways by the clock. */
    .global ai_flip_start
ai_flip_start:
    mov #0x56, r0
    mov.b r0, @(151, gbr)
    mov.l .L_pool_0603F0A8, r4
    mov.l @r4, r4
    rotr r4
    bf/s .L_0603F066
    mov #0x0, r0
    rotl r4
    mov r4, r0
.L_0603F066:
    and #0x3, r0
    rts
    mov.b r0, @(157, gbr)
.L_wpool_0603F06C:
    .2byte 0x007C
.L_wpool_0603F06E:
    .2byte 0x009C
.L_wpool_0603F070:
    .2byte 0xE000
.L_wpool_0603F072:
    .2byte 0x0000
    .balign 4
.L_pool_0603F074:
    .4byte 0xFFFFFFD0
.L_pool_0603F078:
    .4byte 0x00004000
.L_atan2_0603F07C:
    .4byte atan2
.L_matrix_identity_0603F080:
    .4byte matrix_identity
.L_matrix_translate_0603F084:
    .4byte matrix_translate
.L_matrix_rotate_y_0603F088:
    .4byte matrix_rotate_y
.L_matrix_rotate_z_0603F08C:
    .4byte matrix_rotate_z
.L_transform_xz_0603F090:
    .4byte transform_xz
.L_transform_xz_to_xyz_0603F094:
    .4byte transform_xz_to_xyz
.L_pool_0603F098:
    .4byte 0x00000070
.L_pool_0603F09C:
    .4byte DAT_06050644
.L_pool_0603F0A0:
    .4byte 0xFFFD0F63
.L_pool_0603F0A4:
    .4byte AI_STEER_LIMITS
.L_pool_0603F0A8:
    .4byte COURSE_TICKS
.L_tuning_turn_curve_2_0603F0AC:
    .4byte tuning_turn_curve_2
.L_tuning_flip_motion_1_0603F0B0:
    .4byte tuning_flip_motion_1
