/* chase_camera: ours, not in CCE
 * The chase camera behind the car, and the 1P race's framing of it. */

    .balign 4
    /* == Ultimate: camera == */
    /* In: r9 = player, r12 = car, r14 = camera (pivot = car position). */
    /* Sets pitch and roll; returns r0 = camera yaw (+0x142). */
    /* DUSA's pivot 1.0 ahead along the camera yaw is folded into the offset: */
    /* seen from the camera it puts the car at (0, -sin t, -cos t) from the */
    /* pivot, t the camera's downward pitch, whatever the yaw. The setup writes */
    /* views 2 and 3 with it at their view pitch (t varies with the car's pitch */
    /* by a few degrees: under 0.1 apart). So scripts, which keep the pivot on */
    /* the car, can end exactly at the chase framing. */
    /* Outside view switches the offset eases 1/8 per tick to the view's table */
    /* entry: no change after a script, which ends at the chase framing. */
    /* The angles are DUSA's, and so is the view: DUSA tilts it by the roll */
    /* first and looks down after, CCE's draw_view the other way round, which */
    /* on a banked road put the camera beside the car. camera_turn gives the */
    /* camera the three angles that make DUSA's view in CCE's order. */
    /* Two-player: CCE's code (pitch = car pitch / 2 + view pitch; the caller */
    /* already set roll to the car's). The window reflection runs from the car */
    /* effects call (reflection), whatever the camera. */
camera_chase:
    mov.l .L_pool_camera_chase_mode_at, r0
    mov.b @r0, r0
    cmp/eq #2, r0
    bf camera_chase_1p
    mov #0, r3
    mov.w @(12, r12), r0  /* car pitch */
    mov #50, r2
    cmp/gt r0, r3
    addc r3, r0
    shar r0
    add r14, r2
    mov.w @r2, r2  /* view pitch */
    add r2, r0
    mov.w r0, @(12, r14)
    mov.w .L_wpool_camera_cam_yaw, r0
    rts
    mov.w @(r0, r12), r0
camera_chase_1p:
    mov.w .L_wpool_camera_cam_yaw, r0
    mov.w @(r0, r12), r0
    mov.l r0, @-r15
    sts.l pr, @-r15
    mov.l .L_pool_camera_blend_at, r1
    mov.l r1, @(4, r1)  /* for the blend: a script next finds y in the chase's form */
    mov #46, r0
    mov.b @(r0, r14), r0
    tst r0, r0
    bf camera_eased  /* switching views: the transition sets the offset */
    mov #44, r0
    mov.b @(r0, r14), r0
    extu.b r0, r0
    mov r0, r1
    shll r0
    add r1, r0
    shll2 r0  /* view x 12 */
    mov.l .L_pool_camera_views_at, r2
    add r0, r2
    mov r14, r5
    add #20, r5  /* camera offset (x, y, z) */
    mov #3, r6
camera_ease:
    mov.l @r2+, r3
    mov.l @r5, r4
    sub r4, r3
    shar r3
    shar r3
    shar r3
    add r3, r4
    mov.l r4, @r5
    dt r6
    bf/s camera_ease
    add #4, r5
camera_eased:
    mov.w @(12, r12), r0  /* car pitch */
    mov.l .L_pool_camera_pitch_gain, r1
    dmuls.l r0, r1
    sts mach, r1
    sts macl, r2
    xtrct r1, r2
    mov #44, r0
    mov.b @(r0, r14), r0
    cmp/eq #2, r0
    mov.w .L_wpool_camera_view2_pitch, r0  /* DUSA's view 2 */
    bt camera_pitch_base
    mov #50, r0
    mov.w @(r0, r14), r0  /* view pitch */
camera_pitch_base:
    add r0, r2  /* target */
    mov #46, r0
    mov.b @(r0, r14), r0
    tst r0, r0
    bf camera_set_pitch  /* switching views: no smoothing */
    mov.w @(12, r14), r0  /* the last pitch: a script's, or */
    mov.l .L_pool_camera_turned_at, r1
    extu.b r9, r3
    shll2 r3
    add r3, r1
    mov.w @r1+, r3
    cmp/eq r3, r0
    bf camera_smooth_pitch
    mov.w @r1, r0  /* this routine's, before camera_turn */
camera_smooth_pitch:
    sub r0, r2
    mov.l .L_pool_camera_pitch_step, r1
    dmuls.l r1, r2
    sts mach, r1
    sts macl, r2
    xtrct r1, r2
    add r0, r2
camera_set_pitch:
    mov r2, r0
    mov.w r0, @(12, r14)
    mov.l .L_pool_camera_cos_at, r1
    mov.l @(4, r15), r4
    mov.l @(60, r12), r0  /* heading */
    jsr @r1
    sub r0, r4
    mov r0, r2
    mov.w @(16, r12), r0  /* car roll */
    dmuls.l r0, r2
    sts mach, r1
    sts macl, r3
    xtrct r1, r3  /* target */
    extu.b r9, r0
    add r0, r0
    mov.l .L_pool_camera_roll_at, r1
    mov.w @(r0, r1), r4  /* previous, per player */
    sub r4, r3
    mov.w .L_wpool_camera_roll_step, r5
    dmuls.l r5, r3
    sts mach, r5
    sts macl, r3
    xtrct r5, r3
    add r4, r3
    mov.w r3, @(r0, r1)
    /* DUSA's pitch p and roll r, turned about x, z, y, into CCE's z, x, y: */
    /*   roll  = atan2(sin r, cos p cos r) */
    /*   pitch = asin(sin p cos r) */
    /*   yaw  += atan2(-sin p sin r, cos p) */
    /* The pitch is p plus what the roll changes, so that a level road's is p */
    /* to the last bit. */
camera_turn:
    mov.l r8, @-r15
    mov.l r10, @-r15
    mov.l r11, @-r15
    mov.l r13, @-r15
    mov.l .L_pool_camera_sine_cosine_at, r1
    mov.w @(12, r14), r0
    jsr @r1
    mov r0, r5
    mov r5, r8  /* sin p */
    mov r6, r10  /* cos p */
    jsr @r1
    mov r3, r5
    mov r5, r11  /* sin r */
    dmuls.l r6, r8
    sts mach, r0
    sts macl, r13
    xtrct r0, r13  /* sin p cos r */
    dmuls.l r6, r10
    sts mach, r0
    sts macl, r4
    xtrct r0, r4  /* cos p cos r */
    mov.l r4, @-r15
    mov.l .L_pool_camera_atan2_at, r1
    jsr @r1
    mov r11, r5
    mov.w r0, @(16, r14)  /* roll */
    mov.l .L_pool_camera_sine_cosine_at, r1
    jsr @r1
    mov r0, r5
    mov.l @r15+, r4
    dmuls.l r6, r4
    sts mach, r0
    sts macl, r4
    xtrct r0, r4
    dmuls.l r5, r11
    sts mach, r0
    sts macl, r5
    xtrct r0, r5
    add r5, r4  /* cos pitch */
    mov.l .L_pool_camera_atan2_at, r1
    jsr @r1
    mov r13, r5
    mov r0, r13
    mov r10, r4
    mov.l .L_pool_camera_atan2_at, r1
    jsr @r1
    mov r8, r5
    sub r0, r13  /* pitch - p */
    mov.l .L_pool_camera_turned_at, r1
    extu.b r9, r0
    shll2 r0
    add r0, r1
    mov.w @(12, r14), r0  /* p */
    mov.w r0, @(2, r1)
    add r13, r0
    mov.w r0, @(12, r14)
    mov.w r0, @r1
    neg r8, r8
    dmuls.l r8, r11
    sts mach, r0
    sts macl, r5
    xtrct r0, r5
    mov.l .L_pool_camera_atan2_at, r1
    jsr @r1
    mov r10, r4
    mov.l @r15+, r13
    mov.l @r15+, r11
    mov.l @r15+, r10
    mov.l @r15+, r8
    lds.l @r15+, pr
    mov.l @r15+, r1
    rts
    add r1, r0
.L_wpool_camera_cam_yaw:
    .2byte 0x0142
.L_wpool_camera_roll_step:
    .2byte 0x5EBB  /* 0.370 */
.L_wpool_camera_view2_pitch:
    .2byte 0xF300  /* -18.3 deg */
    nop  /* align */
    .balign 4
.L_pool_camera_chase_mode_at:
    .4byte SHARED_MODE
.L_pool_camera_pitch_gain:
    .4byte 0x0000E100  /* 0x384 / 1024 = 0.879 */
.L_pool_camera_pitch_step:
    .4byte 0x000026D8  /* 1 - 0.78125^(2/3) = 0.152 */
.L_pool_camera_views_at:
    .4byte DAT_0604F0A0  /* view offsets, 12 bytes per view */
.L_pool_camera_cos_at:
    .4byte cosine
.L_pool_camera_sine_cosine_at:
    .4byte sine_cosine
.L_pool_camera_atan2_at:
    .4byte atan2
.L_pool_camera_turned_at:
    .4byte .L_wpool_camera_turned
.L_pool_camera_roll_at:
    .4byte .L_wpool_camera_roll
.L_pool_camera_blend_at:
    .4byte .L_pool_camera_blend
.L_wpool_camera_roll:  /* DUSA's roll, a player */
    .2byte 0x0000
    .2byte 0x0000
.L_wpool_camera_turned:  /* the pitch camera_turn gave the camera and DUSA's, a player */
    .2byte 0x0000
    .2byte 0x0000
    .2byte 0x0000
    .2byte 0x0000
    .balign 4
