/* replay_camera: ours, not in CCE
 * Replays run on CCE's camera. */

    .balign 4
    /* == Ultimate: camera == */
    /* Replays on CCE's camera. CCE replays a race by running it again from the */
    /* recorded inputs with the replay flag 06054923 set (from 06013360, at the */
    /* race start). A replay opens in the chase view (0602FCD4) and the buttons */
    /* switch views and trackside cameras on the way: CCE's shots, made for */
    /* CCE's framing, lens and projection centre. With DUSA's framing in the view */
    /* table and the scripts' y they sat 1.3 units lower and looked up from */
    /* under the road. So a replay takes CCE's camera whole, as two-player races */
    /* and CCE's attract demos do: the 1P setup takes the two-player setup's way */
    /* into CCE's framing (cce_view, with the 1P VDP1 setup), which writes CCE's */
    /* lens, projection centre and the cce_camera flag and leaves the script */
    /* blend out; views 2 and 3 run CCE's own code from 060303E6 (pitch = car */
    /* pitch / 2 + view pitch; the caller set roll to the car's). The flag is */
    /* read through the course byte's literal (06054920 + 3). */
    /* Cave: the two-player reflection's old place (patches/reflection.s), in */
    /* the unreferenced function at 0603C994. */
camera_setup_select:
    mov.l .L_pool_camera_sel_course_at, r1
    mov.b @(3, r1), r0  /* the replay flag */
    tst r0, r0
    bf camera_setup_replay
    bra camera_view_1p
    nop
camera_setup_replay:
    mov.l .L_pool_camera_sel_vdp1_1p_at, r3
    bra camera_cce_view
    nop
camera_chase_select:
    mov.l .L_pool_camera_sel_course_at, r1
    mov.b @(3, r1), r0
    tst r0, r0
    bf camera_cce_chase
    bra camera_chase
    nop
camera_cce_chase:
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
    mov.w .L_wpool_camera_sel_cam_yaw, r0
    rts
    mov.w @(r0, r12), r0  /* camera yaw */
.L_wpool_camera_sel_cam_yaw:
    .2byte 0x0142
    nop  /* align */
    .balign 4
.L_pool_camera_sel_course_at:
    .4byte COURSE
.L_pool_camera_sel_vdp1_1p_at:
    .4byte vdp1_setup_one_player
    .balign 4
