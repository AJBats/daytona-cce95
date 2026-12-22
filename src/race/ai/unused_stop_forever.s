/* unused_stop_forever: CCE's 0603F458-0603F4AF
 * Stops for ever. Nothing calls it. */
    .global unused_stop_forever
unused_stop_forever:
.L_0603F458:
    bra .L_0603F458
    nop
.L_wpool_0603F45C:
    .2byte 0x4000
.L_wpool_0603F45E:
    .2byte 0x0000
    .balign 4
.L_pool_0603F460:
    .4byte 0xFFFFFFD0
.L_matrix_identity_0603F464:
    .4byte matrix_identity
.L_matrix_rotate_y_0603F468:
    .4byte matrix_rotate_y
.L_transform_xz_0603F46C:
    .4byte transform_xz
.L_pool_0603F470:
    .4byte 0x00008000
.L_pool_0603F474:
    .4byte 0xFFFFFF6C
.L_pool_0603F478:
    .4byte 0x00000000
.L_pool_0603F47C:
    .4byte 0x00020581
.L_pool_0603F480:
    .4byte DAT_0603F33C
.L_cosine_0603F484:
    .4byte cosine
.L_sine_0603F488:
    .4byte sine
.L_ground_at_0603F48C:
    .4byte ground_at
.L_atan2_0603F490:
    .4byte atan2
.L_pool_0603F494:
    .4byte 0x0001FA5E
.L_pool_0603F498:
    .4byte 0x00039998
.L_pool_0603F49C:
    .4byte 0x00004000
.L_pool_0603F4A0:
    .4byte 0x0001A3D6
.L_pool_0603F4A4:
    .4byte 0x0000006C
.L_pool_0603F4A8:
    .4byte 0x00000080
.L_pool_0603F4AC:
    .4byte 0x00000058
