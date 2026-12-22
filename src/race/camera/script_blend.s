/* script_blend: ours, not in CCE
 * Moves a camera script's height between CCE's framing and the chase camera's. */

    .balign 4
    /* == Ultimate: camera == */
    /* In: r4 = keyframes, r5 = the script (steps a keyframe, keyframes), the */
    /* camera at *06052094 with its keyframe at +60 and step at +62. Once the 1P */
    /* setup has put the chase framing in the view table and the keyframes (not */
    /* in two-player races, nor in the attract before a 1P race): the bias is our */
    /* chase y's lead on CCE's times the weight of chase keyframes where the */
    /* script is, ((this one's ? steps - step : 0) + (the next's ? step : 0)) / */
    /* steps, and y takes its change. A script that starts */
    /* from the chase finds y with its view's lead in it (views 2, 3), from */
    /* views 0 and 1 without. The reset between scripts and the pit lane's ease */
    /* back aim at CCE's y plus the bias, so the next script or the chase takes */
    /* over with y as it was. */
camera_script_blend:
    mov.l .L_pool_camera_sb_framing_at, r3
    mov.l .L_pool_camera_sb_view2_at, r0
    mov.l @r0, r0
    mov.l @r3, r1
    cmp/eq r1, r0
    bf camera_sb_play  /* CCE's framing in the view table: two players, or no 1P race yet */
    sts.l macl, @-r15
    mov.l .L_pool_camera_sb_cam_at, r6
    mov.l @r6, r6
    mov.l .L_pool_camera_sb_blend_at, r7
    mov.l @(4, r7), r0
    tst r0, r0
    bt camera_sb_weight
    mov #0, r2
    mov.l r2, @(4, r7)
    mov #CAM_VIEW, r0
    mov.b @(r0, r6), r0  /* view */
    add #-2, r0
    mov #2, r1
    cmp/hs r1, r0
    bt camera_sb_lead
    shll2 r0
    shll r0  /* view 3's entries 8 bytes on */
    add r3, r0
    mov.l @r0, r2  /* our chase y */
    mov.l @(24, r0), r1  /* CCE's */
    sub r1, r2
camera_sb_lead:
    mov.l r2, @r7
camera_sb_weight:
    mov.w @r5, r1  /* steps */
    mov #CAM_SCRIPT_TICKS, r0
    mov.w @(r0, r6), r2  /* step */
    mov #CAM_SCRIPT_KEY, r0
    mov.w @(r0, r6), r0  /* keyframe */
    shll2 r0
    shll r0
    add r4, r0
    mov.l @(4, r3), r7  /* the chase keyframes' distance */
    mov.l @(8, r0), r3  /* the next keyframe's */
    cmp/eq r7, r3
    mov #0, r3
    bf camera_sb_this
    mov r2, r3
camera_sb_this:
    mov.l @r0, r0  /* this one's */
    cmp/eq r7, r0
    bf camera_sb_bias
    add r1, r3
    sub r2, r3
camera_sb_bias:
    mov.l .L_pool_camera_sb_framing_at, r7
    mov.l @r7, r0
    mov.l @(24, r7), r7
    sub r7, r0  /* the chase's lead, 1.286 */
    mul.l r0, r3
    sts macl, r3
    mov #-1, r7
    shll8 r7  /* the divider, FFFFFF00 */
    stc sr, r2
    mov r2, r0
    or #0xF0, r0
    .balign 4
.L_pool_0603CCD8:
    ldc r0, sr
    mov.l r1, @r7
    mov.l r3, @(4, r7)
    mov.l @(4, r7), r3  /* bias */
    ldc r2, sr
    mov.l .L_pool_camera_sb_blend_at, r7
    mov.l @r7, r0
    mov.l r3, @r7
    sub r0, r3
    mov.l @(CAM_OFFSET_Y, r6), r0  /* offset y */
    add r3, r0
    mov.l r0, @(CAM_OFFSET_Y, r6)
    mov.l .L_pool_camera_sb_framing_at, r0
    mov.l @(24, r0), r0  /* CCE's y */
    mov.l @r7, r3
    add r3, r0
    mov.l .L_pool_camera_sb_reset_y_at, r1
    mov.l r0, @r1
    mov.l .L_pool_camera_sb_pit_y_at, r1
    mov.l r0, @r1
    lds.l @r15+, macl
camera_sb_play:
    mov.l .L_pool_camera_sb_back_at, r1
    mov.l r14, @-r15
    mov #CAM_SCRIPT_KEY, r0
    mov.l r13, @-r15
    mov.l r12, @-r15
    mov.l r11, @-r15
    jmp @r1
    mov.l r10, @-r15
    nop  /* align */
    .balign 4
.L_pool_camera_sb_view2_at:
    .4byte .L_wpool_0604F0BC
.L_pool_camera_sb_cam_at:
    .4byte CAMERA
.L_pool_camera_sb_blend_at:
    .4byte .L_pool_camera_blend
.L_pool_camera_sb_framing_at:
    .4byte .L_pool_camera_framing_dusa
.L_pool_camera_sb_reset_y_at:
    .4byte .L_pool_06030788
.L_pool_camera_sb_pit_y_at:
    .4byte .L_pool_0603087C
.L_pool_camera_sb_back_at:
    .4byte DAT_060308CC
    .balign 4
