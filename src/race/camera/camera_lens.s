/* camera_lens: ours, not in CCE
 * The lens to set when the view changes. */

    .balign 4
    /* == Ultimate: camera == */
    /* Cave: the unreferenced function at 0603C994, after ending_select. */
camera_lens_select:
    mov.l .L_pool_camera_ls_course_at, r1
    mov.b @(3, r1), r0  /* the replay flag */
    tst r0, r0
    bt camera_ls_set
    mov r4, r0
    tst #0x20, r0
    bt camera_ls_set  /* two-player's 0x80 stays */
    mov #-32, r4
    extu.b r4, r4  /* 0xE0, CCE's lens */
camera_ls_set:
    mov.l .L_pool_camera_ls_setter_at, r1
    jmp @r1
    nop
    .balign 4
.L_pool_camera_ls_course_at:
    .4byte COURSE
.L_pool_camera_ls_setter_at:
    .4byte set_lens
    .balign 4
