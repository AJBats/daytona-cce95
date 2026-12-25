/* framing_setup: ours, not in CCE
 * Picks DUSA's or CCE's camera at the start of a race and writes its framing, lens and centre
 * into the tables and constants the cameras read. */

    .balign 4
    /* == Ultimate: camera == */
    /* Render setups, once a race: pick the camera (DUSA's in 1P races and our */
    /* attract's DUSA demos; CCE's in two-player races and CCE's attract demos) */
    /* and write its chase framing into the view table (views 2 and 3 offset y, */
    /* z; view 2 pitch), the scripts' chase keyframes (the 21 whose pitch is */
    /* either camera's) and y literals (view 2's), its lens and projection centre */
    /* into the race start's and the VDP1 setup's literals, clear the blend, then */
    /* go on to the VDP1 setup they called. */
camera_view_2p:
    mov.l .L_pool_camera_vdp1_2p_at, r3
camera_cce_view:
    mov.l .L_pool_camera_framing_at, r7
camera_cce_framing:
    bra camera_set_framing
    add #24, r7
camera_view_1p:
    mov.l .L_pool_camera_vdp1_1p_at, r3
    mov.l .L_pool_camera_framing_at, r7
    mov.l .L_pool_camera_demo_at, r1
    mov.b @r1, r1
    tst r1, r1
    bt camera_set_framing  /* a race */
    mov.l .L_pool_camera_choice_at, r1
    mov.b @r1, r1
    tst r1, r1
    bf camera_cce_framing  /* Options' ATTRACT : CCE */
    mov.l .L_pool_camera_course_at, r1
    mov.b @r1, r1
    mov #2, r2
    cmp/gt r2, r1
    bt camera_cce_framing  /* CCE's own course: CCE's demo */
camera_set_framing:
    mov.l .L_pool_camera_view2_offset_at, r1
    mov.l @r7+, r4
    mov.l r4, @r1  /* view 2 offset y, the scripts' after a reset */
    mov.l @r7+, r5
    mov.l r5, @(4, r1)  /* view 2 offset z, the scripts' chase keyframe distance */
    mov.l @r7+, r2
    mov.l r2, @(12, r1)  /* view 3 offset y */
    mov.l @r7+, r2
    mov.l r2, @(16, r1)  /* view 3 offset z */
    mov.w @r7+, r0
    mov.w r0, @(24, r1)  /* view 2 pitch */
    mov r0, r6
    mov.w @r7+, r0
    mov.l .L_pool_camera_lens_at, r2
    mov.w r0, @r2
    mov.w @r7+, r0
    mov.l .L_pool_camera_centre_at, r2
    mov.w r0, @r2
    mov.w @r7, r0
    mov.l .L_pool_camera_setup_blend_at, r2
    mov.w r0, @(8, r2)  /* cce_camera */
    mov #0, r0
    mov.l r0, @r2
    mov.l r4, @(4, r2)  /* the race's first script finds y at the view's (nonzero) */
    mov.l .L_pool_camera_reset_y_at, r0
    mov.l r4, @r0
    mov.l .L_pool_camera_pit_y_at, r0
    mov.l r4, @r0
    mov.l .L_pool_camera_framing_at, r2
    mov.w @(16, r2), r0
    mov r0, r7  /* DUSA's chase pitch */
    add #24, r2
    mov.w @(16, r2), r0
    mov r0, r4  /* CCE's */
    add #28, r1  /* the keyframe tables, 0604F0D8 */
    mov.w .L_wpool_camera_keyframe_longs, r2
camera_keyframe:
    mov.w @(4, r1), r0
    cmp/eq r7, r0
    bt camera_chase_keyframe
    cmp/eq r4, r0
    bf camera_keyframe_next
camera_chase_keyframe:
    mov.l r5, @r1
    mov r6, r0
    mov.w r0, @(4, r1)
camera_keyframe_next:
    dt r2
    bf/s camera_keyframe
    add #4, r1
    jmp @r3
    nop
.L_wpool_camera_keyframe_longs:
    .2byte 0x00B4  /* to 0604F3A8 */
    nop  /* align */
    .balign 4
.L_pool_camera_vdp1_1p_at:
    .4byte vdp1_setup_one_player
.L_pool_camera_vdp1_2p_at:
    .4byte vdp1_setup_two_player
.L_pool_camera_view2_offset_at:
    .4byte .L_wpool_0604F0BC
.L_pool_camera_framing_at:
    .4byte .L_pool_camera_framing_dusa
.L_pool_camera_demo_at:
    .4byte IS_ATTRACT  /* the attract's demo (1-5), 0 in races */
.L_pool_camera_choice_at:
    .4byte SHARED_ATTRACT  /* ATTRACT : 0 ORIGINAL, 1 CCE */
.L_pool_camera_course_at:
    .4byte COURSE  /* 3, 4: National Park, Desert City */
.L_pool_camera_lens_at:
    .4byte .L_wpool_06034D6A
.L_pool_camera_centre_at:
    .4byte .L_wpool_06047A06
.L_pool_camera_reset_y_at:
    .4byte .L_pool_06030788
.L_pool_camera_pit_y_at:
    .4byte .L_pool_0603087C
.L_pool_camera_setup_blend_at:
    .4byte .L_pool_camera_blend
.L_pool_camera_framing_dusa:  /* 24 bytes, framing_cce after it */
    .4byte 0xFFFFAFB3  /* view 2: y -0.314 */
    .4byte 0x00048CEC  /* z 4.550 */
    .4byte 0xFFFD0B2A  /* view 3: y -2.956 */
    .4byte 0x00098326  /* z 9.512 */
    .2byte 0xF300  /* pitch -18.3 deg */
    .2byte 0x00A0  /* lens */
    .2byte 0x0087  /* projection centre, VDP1 local y */
    .2byte 0x0000  /* CCE's camera */
    .balign 4
.L_pool_camera_framing_cce:
    .4byte 0xFFFE6667  /* -1.6 */
    .4byte 0x00070000  /* 7.0 */
    .4byte 0xFFFD3334  /* -2.8 */
    .4byte 0x000A8000  /* 10.5 */
    .2byte 0xFB61  /* -6.5 deg */
    .2byte 0x00E0
    .2byte 0x0070
    .2byte 0x0001
    .balign 4
.L_pool_camera_blend:
    .4byte 0x00000000  /* the bias a script's y carries */
    .4byte 0x00000000  /* nonzero: the chase ran since a script last did */
.L_wpool_camera_cce_camera:
    .2byte 0x0000
    .balign 4
