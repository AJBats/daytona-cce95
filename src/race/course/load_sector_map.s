/* load_sector_map: CCE's 06033970-06033A77
 * Loads the course's sectors and blocks, CSx_BLK.BIN or the ones for other modes. */
    .global load_sector_map
load_sector_map:
    mov.l r14, @-r15
    sts.l pr, @-r15
    mov.l .L_pool_06033A60, r3
    add #-0x10, r15
    mov.b @r3, r0
    cmp/eq #0x0, r0
    bt .L_06033992
    cmp/eq #0x1, r0
    bt .L_06033998
    cmp/eq #0x2, r0
    bt .L_0603399E
    cmp/eq #0x3, r0
    bt .L_06033992
    cmp/eq #0x4, r0
    bt .L_06033992
    bra .L_060339A0
    nop
.L_06033992:
    mov.l .L_pool_06033A64, r5
    bra .L_060339A0
    nop
.L_06033998:
    mov.l .L_pool_06033A68, r5
    bra .L_060339A0
    nop
.L_0603399E:
    mov.l .L_pool_06033A6C, r5
.L_060339A0:
    mov r15, r14
    bra .L_060339AC
    mov r14, r6
.L_060339A6:
    mov.b @r5+, r3
    mov.b r3, @r6
    add #1, r6
.L_060339AC:
    mov.b @r5, r2
    tst r2, r2
    bf .L_060339A6
    mov #0x0, r3
    mov.l .L_pool_06033A70, r5
    mov r4, r0
    mov.b r3, @r6
    add #0x30, r0
    mov.l .L_sector_map_load_06033A74, r3
    mov.b r0, @(2, r14)
    jsr @r3
    mov r14, r4
    add #0x10, r15
    lds.l @r15+, pr
    rts
    mov.l @r15+, r14
    .balign 4
.L_TWO_PLAYER_060339CC:
    .4byte TWO_PLAYER
.L_pool_060339D0:
    .4byte coursex_mdl_text
.L_pool_060339D4:
    .4byte csx_2_mdl_text
.L_pool_060339D8:
    .4byte COURSE_MODELS
.L_load_models_060339DC:
    .4byte load_models
.L_load_textures_060339E0:
    .4byte load_textures
.L_move_texture_list_060339E4:
    .4byte move_texture_list
.L_pool_060339E8:
    .4byte COURSE_MODEL_BF
.L_pool_060339EC:
    .4byte COURSE_MODEL_C0
.L_pool_060339F0:
    .4byte COURSE_MODEL_A9
.L_pool_060339F4:
    .4byte COURSE_MODEL_182
.L_pool_060339F8:
    .4byte COURSE_MODEL_183
.L_pool_060339FC:
    .4byte COURSE_MODEL_144
.L_pool_06033A00:
    .4byte COURSE_MODEL_28B
.L_pool_06033A04:
    .4byte COURSE_MODEL_28C
.L_pool_06033A08:
    .4byte COURSE_MODEL_28A
.L_pool_06033A0C:
    .4byte COURSE_MODEL_328
.L_pool_06033A10:
    .4byte COURSE_MODEL_329
.L_pool_06033A14:
    .4byte COURSE_MODEL_327
.L_pool_06033A18:
    .4byte COURSE_MODEL_3AB
.L_pool_06033A1C:
    .4byte COURSE_MODEL_3AC
.L_pool_06033A20:
    .4byte COURSE_MODEL_3AA
.L_pool_06033A24:
    .4byte COURSE_MODEL_457
.L_pool_06033A28:
    .4byte COURSE_MODEL_458
.L_pool_06033A2C:
    .4byte COURSE_MODEL_456
.L_pool_06033A30:
    .4byte COURSE_MODEL_4DD
.L_pool_06033A34:
    .4byte COURSE_MODEL_4DE
.L_pool_06033A38:
    .4byte COURSE_MODEL_4DC
.L_pool_06033A3C:
    .4byte COURSE_MODEL_5E6
.L_pool_06033A40:
    .4byte COURSE_MODEL_5E7
.L_pool_06033A44:
    .4byte COURSE_MODEL_5E5
.L_pool_06033A48:
    .4byte COURSE_MODEL_683
.L_pool_06033A4C:
    .4byte COURSE_MODEL_684
.L_pool_06033A50:
    .4byte COURSE_MODEL_682
.L_pool_06033A54:
    .4byte COURSE_MODEL_70C
.L_pool_06033A58:
    .4byte COURSE_MODEL_70D
.L_pool_06033A5C:
    .4byte COURSE_MODEL_705
.L_pool_06033A60:
    .4byte SHARED_MODE
.L_pool_06033A64:
    .4byte csx_blk_bin_text
.L_pool_06033A68:
    .4byte csx_1_blk_text
.L_pool_06033A6C:
    .4byte csx_2_blk_text
.L_pool_06033A70:
    .4byte SECTOR_MAP_FILE
.L_sector_map_load_06033A74:
    .4byte sector_map_load
