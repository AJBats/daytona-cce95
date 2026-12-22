/* camera_pick: ours, not in CCE
 * Points the chase camera and the scripts at the state of the camera that runs. */

    .balign 4
    /* == Ultimate: camera == */
    /* Each camera keeps its own blend state. In Link Battle (and XBAND) every */
    /* Saturn runs both players' cameras, its own player's on screen: the */
    /* rolling start's first script calls came for camera 0 first, which took the */
    /* one-shot "the chase ran" mark and the bias, so camera 1 (Player 2's */
    /* screen) kept the chase's y through CCE's shots, 1.29 units low, under the */
    /* road at the start. Camera 0 (06051FAC) keeps blend, which the setup */
    /* resets; camera 1 (06052020) has its own in the race block (src/race_block.s, */
    /* blend_cam1), which the block's copy at every race start resets. The two */
    /* entries point the chase's and the blend's literals at the camera's state. */
    /* One player races only camera 0; two-player races leave the blend out. */
    /* Cave: the unreferenced function at 0603C994, after lens_select. */
camera_pick_chase:  /* 060303E6's call, r14 = the camera */
    mov.l .L_pool_camera_pk_chase_go, r2
    mov.l .L_pool_camera_pk_chase_lit, r3
    mov.l .L_pool_camera_pk_cam_at, r1
    bra camera_pick
    mov r14, r0
camera_pick_script:  /* 060308C0's jump, r4/r5 the script player's */
    mov.l .L_pool_camera_pk_script_go, r2
    mov.l .L_pool_camera_pk_script_lit, r3
    mov.l .L_pool_camera_pk_cam_at, r1
    mov.l @r1, r0  /* the camera */
camera_pick:
    add #-116, r1  /* camera 1, 06052020 */
    cmp/eq r1, r0
    mov.l .L_pool_camera_pk_blend_cam1, r0
    bt camera_pick_set
    mov.l .L_pool_camera_pk_blend, r0
camera_pick_set:
    jmp @r2
    mov.l r0, @r3
    .balign 4
.L_pool_camera_pk_chase_go:
    .4byte camera_chase_select
.L_pool_camera_pk_chase_lit:
    .4byte .L_pool_camera_blend_at
.L_pool_camera_pk_cam_at:
    .4byte CAMERA  /* the camera running */
.L_pool_camera_pk_script_go:
    .4byte camera_script_blend
.L_pool_camera_pk_script_lit:
    .4byte .L_pool_camera_sb_blend_at
.L_pool_camera_pk_blend_cam1:
    .4byte 0x060189DC  /* src/race_block.s, blend_cam1 */
.L_pool_camera_pk_blend:
    .4byte .L_pool_camera_blend
    .balign 4
