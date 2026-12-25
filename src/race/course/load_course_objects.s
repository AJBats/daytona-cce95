/* load_course_objects: CCE's 060410B2-0604148B
 * Loads the models and pictures of the things that move or change along the course. */
    .global load_course_objects
load_course_objects:
    mov.l r14, @-r15
    mov.l r8, @-r15
    sts.l pr, @-r15
    mov.l .L_pool_06041174, r3
    mov.l .L_pool_06041178, r2
    mov.l .L_COURSE_0604117C, r0
    mov.b @r0, r1
    mov.l .L_pool_06041180, r5
    add #0x30, r1
    mov.l .L_pool_06041184, r4
    mov.b r1, @r2
    mov.b r1, @r3
    mov.l .L_load_models_06041188, r3
    jsr @r3
    nop
    mov.l .L_pool_06041180, r5
    mov.l .L_pool_0604118C, r4
    mov.l .L_load_textures_06041190, r2
    jsr @r2
    nop
    mov.l .L_pool_06041194, r3
    mov.l .L_pool_06041198, r2
    mov.l @r3, r6
    mov.l @r2, r5
    mov.l .L_pool_0604119C, r1
    mov.l .L_move_texture_list_060411A0, r3
    jsr @r3
    mov.l @r1, r4
    mov.l .L_COURSE_0604117C, r2
    mov.b @r2, r0
    extu.b r0, r0
    cmp/eq #0x0, r0
    bt .L_060411A4
    cmp/eq #0x1, r0
    bf .L_060410FC
    bra .L_060412F0
    nop
.L_060410FC:
    cmp/eq #0x2, r0
    bf .L_06041104
    bra .L_0604147C
    nop
.L_06041104:
    cmp/eq #0x3, r0
    bf .L_0604110C
    bra .L_0604147C
    nop
.L_0604110C:
    cmp/eq #0x4, r0
    bf .L_06041114
    bra .L_0604147C
    nop
.L_06041114:
    bra .L_06041484
    nop
    .balign 4
.L_pool_06041118:
    .4byte COURSE_RANDOM
.L_pool_0604111C:
    .4byte COURSE_TICKS
.L_pool_06041120:
    .4byte COURSE_PICTURES
.L_pool_06041124:
    .4byte COURSE_MODEL_153
.L_pool_06041128:
    .4byte COURSE_MODEL_154
.L_pool_0604112C:
    .4byte COURSE_MODEL_155
.L_pool_06041130:
    .4byte COURSE_MODEL_156
.L_pool_06041134:
    .4byte COURSE_MODEL_157
.L_pool_06041138:
    .4byte COURSE_MODEL_147
.L_pool_0604113C:
    .4byte WIN_PICTURES
.L_pool_06041140:
    .4byte COURSE_MODEL_15E
.L_pool_06041144:
    .4byte COURSE_MODEL_15F
.L_pool_06041148:
    .4byte COURSE_MODEL_160
.L_pool_0604114C:
    .4byte COURSE_MODEL_161
.L_pool_06041150:
    .4byte COURSE_MODEL_180
.L_pool_06041154:
    .4byte COURSE_MODEL_181
.L_pool_06041158:
    .4byte WIN_PICTURES_2
.L_pool_0604115C:
    .4byte COURSE_MODEL_158
.L_pool_06041160:
    .4byte COURSE_MODEL_159
.L_pool_06041164:
    .4byte COURSE_MODEL_15A
.L_pool_06041168:
    .4byte COURSE_MODEL_15B
.L_pool_0604116C:
    .4byte COURSE_MODEL_15C
.L_pool_06041170:
    .4byte COURSE_MODEL_15D
.L_pool_06041174:
    .4byte obj_mdl_text
.L_pool_06041178:
    .4byte obj_tex_text
.L_COURSE_0604117C:
    .4byte COURSE
.L_pool_06041180:
    .4byte OBJECT_MODELS
.L_pool_06041184:
    .4byte DAT_0604EC54
.L_load_models_06041188:
    .4byte load_models
.L_pool_0604118C:
    .4byte DAT_0604EC5F
.L_load_textures_06041190:
    .4byte load_textures
.L_pool_06041194:
    .4byte OBJECT_MODEL_30
.L_pool_06041198:
    .4byte OBJECT_MODEL_31
.L_pool_0604119C:
    .4byte OBJECT_MODELS
.L_move_texture_list_060411A0:
    .4byte move_texture_list
.L_060411A4:
    mov.l .L_pool_0604128C, r4
    mov #0x6, r8
    mov.l .L_pool_06041290, r1
    mov.l @r1, r3
    mov.l .L_pool_06041298, r2
    mov.w @(4, r3), r0
    mov.l .L_pool_06041294, r3
    mov.w r0, @r4
    mov.l @r3, r0
    mov.w @(4, r0), r0
    mov.w r0, @(6, r4)
    mov.w r0, @(2, r4)
    mov.l @r2, r0
    mov.w @(4, r0), r0
    mov.l .L_pool_060412A4, r2
    mov.w r0, @(4, r4)
    mov.l .L_pool_0604129C, r4
    mov.l @r4, r1
    mov.w @(4, r1), r0
    mov.l .L_pool_060412A0, r1
    mov.w r0, @r1
    mov.l @r4, r3
    mov.l @r2, r0
    mov.l .L_pool_060412A8, r2
    mov.l @r2, r1
    mov.w .L_wpool_0604128A, r2
    add r1, r8
    mov #0x6, r1
    mov.w r2, @r8
    add r0, r1
    mov.w r2, @r1
    mov r2, r0
    mov.l .L_pool_060412AC, r4
    mov.w r0, @(6, r3)
    mov.l .L_pool_060412B0, r2
    mov.l @r2, r3
    mov.l .L_pool_060412B8, r1
    mov.w @(4, r3), r0
    mov.l .L_pool_060412B4, r3
    mov.w r0, @r4
    mov.l @r3, r0
    mov.w @(4, r0), r0
    mov.l .L_pool_060412BC, r2
    mov.w r0, @(2, r4)
    mov.l @r1, r0
    mov.w @(4, r0), r0
    mov.w r0, @(4, r4)
    mov.b @r2, r0
    cmp/eq #0x2, r0
    bf .L_0604120C
    bra .L_06041484
    nop
.L_0604120C:
    mov.l .L_pool_060412C0, r5
    mov.l .L_pool_060412C4, r4
    mov.l .L_pool_060412C8, r3
    mov.l @r3, r1
    mov.l .L_pool_060412D0, r2
    add #0x4, r1
    mov.l .L_pool_060412D4, r3
    mov.l r1, @r5
    mov.w @r1, r0
    mov.w r0, @r4
    mov.l .L_pool_060412CC, r1
    mov.l @r1, r0
    mov.l .L_pool_060412D8, r1
    add #0x4, r0
    mov.l r0, @(4, r5)
    mov.w @r0, r0
    mov.w r0, @(2, r4)
    mov.l @r2, r0
    add #0x4, r0
    mov.l r0, @(8, r5)
    mov.w @r0, r0
    mov.w r0, @(4, r4)
    mov.l @r3, r0
    add #0x4, r0
    mov.l r0, @(12, r5)
    mov.w @r0, r0
    mov.w r0, @(6, r4)
    mov.l @r1, r0
    add #0x4, r0
    mov.l r0, @(16, r5)
    mov.w @r0, r0
    mov.w r0, @(8, r4)
    mov.l .L_pool_060412DC, r2
    mov.l @r2, r0
    mov.l .L_pool_060412E0, r3
    add #0x4, r0
    mov.l .L_pool_060412E4, r1
    mov.l r0, @(20, r5)
    mov.w @r0, r0
    mov.w r0, @(10, r4)
    mov.l @r3, r0
    add #0x4, r0
    mov.l r0, @(24, r5)
    mov.w @r0, r0
    mov.l .L_pool_060412E8, r2
    mov.w r0, @(12, r4)
    mov.l @r1, r0
    add #0x4, r0
    mov.l r0, @(28, r5)
    mov.w @r0, r0
    mov.l .L_pool_060412EC, r3
    mov.w r0, @(14, r4)
    mov.l @r2, r0
    add #0x4, r0
    mov.l r0, @(32, r5)
    mov.w @r0, r0
    mov.w r0, @(16, r4)
    mov.l @r3, r0
    add #0x4, r0
    mov.l r0, @(36, r5)
    mov.w @r0, r0
    bra .L_06041484
    mov.w r0, @(18, r4)
.L_wpool_0604128A:
    .2byte 0x0440
    .balign 4
.L_pool_0604128C:
    .4byte COURSE_0_BLINK_PICTURES
.L_pool_06041290:
    .4byte COURSE_MODEL_B0
.L_pool_06041294:
    .4byte COURSE_MODEL_B5
.L_pool_06041298:
    .4byte COURSE_MODEL_B6
.L_pool_0604129C:
    .4byte COURSE_MODEL_BC
.L_pool_060412A0:
    .4byte SLOT_PICTURE
.L_pool_060412A4:
    .4byte COURSE_MODEL_BD
.L_pool_060412A8:
    .4byte COURSE_MODEL_BE
.L_pool_060412AC:
    .4byte WIN_PICTURES
.L_pool_060412B0:
    .4byte COURSE_MODEL_AC
.L_pool_060412B4:
    .4byte COURSE_MODEL_AE
.L_pool_060412B8:
    .4byte COURSE_MODEL_AA
.L_pool_060412BC:
    .4byte SHARED_MODE
.L_pool_060412C0:
    .4byte BOARD_DIGITS
.L_pool_060412C4:
    .4byte BOARD_DIGIT_PICTURES
.L_pool_060412C8:
    .4byte COURSE_MODEL_AB
.L_pool_060412CC:
    .4byte COURSE_MODEL_AD
.L_pool_060412D0:
    .4byte COURSE_MODEL_B1
.L_pool_060412D4:
    .4byte COURSE_MODEL_B3
.L_pool_060412D8:
    .4byte COURSE_MODEL_B2
.L_pool_060412DC:
    .4byte COURSE_MODEL_B4
.L_pool_060412E0:
    .4byte COURSE_MODEL_B7
.L_pool_060412E4:
    .4byte COURSE_MODEL_BA
.L_pool_060412E8:
    .4byte COURSE_MODEL_B9
.L_pool_060412EC:
    .4byte COURSE_MODEL_B8
.L_060412F0:
    bsr keep_moving_pictures
    nop
    mov.l .L_pool_0604152C, r4
    mov.l .L_pool_06041530, r2
    mov.l .L_pool_06041534, r1
    mov.l @r2, r3
    mov.w @r3, r0
    mov.w r0, @r4
    mov.w @(2, r3), r0
    mov.w r0, @(2, r4)
    mov.w @(4, r3), r0
    mov.w r0, @(4, r4)
    mov.w @(6, r3), r0
    mov.w r0, @(6, r4)
    mov.l @r1, r3
    mov.w @r3, r0
    mov.w r0, @(8, r4)
    mov.w @(2, r3), r0
    mov.w r0, @(10, r4)
    mov.w @(4, r3), r0
    mov.w r0, @(12, r4)
    mov.w @(6, r3), r0
    mov.l .L_pool_06041538, r3
    mov.w r0, @(14, r4)
    mov.b @r3, r0
    cmp/eq #0x2, r0
    bf .L_0604132A
    bra .L_06041484
    nop
.L_0604132A:
    mov.l .L_pool_0604153C, r14
    mov.l .L_pool_06041540, r2
    mov r14, r4
    mov.l @r2, r0
    mov r4, r5
    mov.w @(4, r0), r0
    mov r4, r6
    mov.l .L_pool_06041554, r2
    mov r4, r7
    mov.w r0, @r4
    add #0x14, r5
    mov.l .L_pool_06041544, r0
    add #0x28, r6
    mov.l @r0, r1
    add #0x3C, r7
    mov.w @(4, r1), r0
    mov.w r0, @r5
    mov.l .L_pool_06041548, r1
    mov.l @r1, r3
    mov.w @(4, r3), r0
    mov.w r0, @r6
    mov.l .L_pool_0604154C, r0
    mov.l @r0, r3
    mov.w @(4, r3), r0
    mov.w r0, @r7
    mov.l .L_pool_06041550, r3
    mov.l @r3, r0
    mov.w @(4, r0), r0
    mov.w r0, @(2, r4)
    mov.l @r2, r0
    mov.w @(4, r0), r0
    mov.w r0, @(2, r5)
    mov.l .L_pool_06041558, r1
    mov.l .L_pool_0604155C, r3
    mov.l @r1, r0
    mov.l .L_pool_06041560, r2
    mov.w @(4, r0), r0
    mov.l .L_pool_06041564, r1
    mov.w r0, @(2, r6)
    mov.l @r3, r0
    mov.w @(4, r0), r0
    mov.l .L_pool_06041568, r3
    mov.w r0, @(2, r7)
    mov.l @r2, r0
    mov.w @(4, r0), r0
    mov.l .L_pool_0604156C, r2
    mov.w r0, @(4, r4)
    mov.l @r1, r0
    mov.w @(4, r0), r0
    mov.l .L_pool_06041570, r1
    mov.w r0, @(4, r5)
    mov.l @r3, r0
    mov.w @(4, r0), r0
    mov.l .L_pool_06041574, r3
    mov.w r0, @(4, r6)
    mov.l @r2, r0
    mov.w @(4, r0), r0
    mov.w r0, @(4, r7)
    mov.l @r1, r0
    mov.w @(4, r0), r0
    mov.w r0, @(6, r4)
    mov.l @r3, r0
    mov.w @(4, r0), r0
    mov.w r0, @(6, r5)
    mov.l .L_pool_06041578, r2
    mov.l .L_pool_0604157C, r1
    mov.l @r2, r0
    mov.l .L_pool_06041580, r3
    mov.w @(4, r0), r0
    mov.l .L_pool_06041584, r2
    mov.w r0, @(6, r6)
    mov.l @r1, r0
    mov.w @(4, r0), r0
    mov.l .L_pool_06041588, r1
    mov.w r0, @(6, r7)
    mov.l @r3, r0
    mov.w @(4, r0), r0
    mov.l .L_pool_0604158C, r3
    mov.w r0, @(8, r4)
    mov.l @r2, r0
    mov.w @(4, r0), r0
    mov.l .L_pool_06041590, r2
    mov.w r0, @(8, r5)
    mov.l @r1, r0
    mov.w @(4, r0), r0
    mov.l .L_pool_06041594, r1
    mov.w r0, @(8, r6)
    mov.l @r3, r0
    mov.w @(4, r0), r0
    mov.w r0, @(8, r7)
    mov.l @r2, r0
    mov.w @(4, r0), r0
    mov.w r0, @(10, r4)
    mov.l @r1, r0
    mov.w @(4, r0), r0
    mov.w r0, @(10, r5)
    mov.l .L_pool_06041598, r3
    mov.l .L_pool_0604159C, r2
    mov.l @r3, r0
    mov.l .L_pool_060415A0, r1
    mov.w @(4, r0), r0
    mov.l .L_pool_060415A4, r3
    mov.w r0, @(10, r6)
    mov.l @r2, r0
    mov.w @(4, r0), r0
    mov.l .L_pool_060415A8, r2
    mov.w r0, @(10, r7)
    mov.l @r1, r0
    mov.w @(4, r0), r0
    mov.l .L_pool_060415AC, r1
    mov.w r0, @(12, r4)
    mov.l @r3, r0
    mov.w @(4, r0), r0
    mov.l .L_pool_060415B0, r3
    mov.w r0, @(12, r5)
    mov.l @r2, r0
    mov.w @(4, r0), r0
    mov.l .L_pool_060415B4, r2
    mov.w r0, @(12, r6)
    mov.l @r1, r0
    mov.w @(4, r0), r0
    mov.w r0, @(12, r7)
    mov.l @r3, r0
    mov.w @(4, r0), r0
    mov.w r0, @(14, r4)
    mov.l @r2, r0
    mov.w @(4, r0), r0
    mov.w r0, @(14, r5)
    mov.l .L_pool_060415B8, r1
    mov.l .L_pool_060415BC, r3
    mov.l @r1, r0
    mov.l .L_pool_060415C0, r2
    mov.w @(4, r0), r0
    mov.l .L_pool_060415C4, r1
    mov.w r0, @(14, r6)
    mov.l @r3, r0
    mov.w @(4, r0), r0
    mov.l .L_pool_060415C8, r3
    mov.w r0, @(14, r7)
    mov.l @r2, r0
    mov.w @(4, r0), r0
    mov.l .L_pool_060415CC, r2
    mov.w r0, @(16, r4)
    mov.l @r1, r0
    mov.w @(4, r0), r0
    mov.l .L_pool_060415D0, r1
    mov.w r0, @(16, r5)
    mov.l @r3, r0
    mov.w @(4, r0), r0
    mov.l .L_pool_060415D4, r3
    mov.w r0, @(16, r6)
    mov.l @r2, r0
    mov.w @(4, r0), r0
    mov.w r0, @(16, r7)
    mov.l @r1, r0
    mov.w @(4, r0), r0
    mov.w r0, @(18, r4)
    mov.l @r3, r0
    mov.w @(4, r0), r0
    mov.w r0, @(18, r5)
    mov.l .L_pool_060415D8, r2
    mov.l .L_pool_060415DC, r1
    mov.l @r2, r0
    mov.w @(4, r0), r0
    mov.w r0, @(18, r6)
    mov.l @r1, r0
    mov.w @(4, r0), r0
    bra .L_06041484
    mov.w r0, @(18, r7)
.L_0604147C:
    lds.l @r15+, pr
    mov.l @r15+, r8
    bra keep_moving_pictures
    mov.l @r15+, r14
.L_06041484:
    lds.l @r15+, pr
    mov.l @r15+, r8
    rts
    mov.l @r15+, r14
