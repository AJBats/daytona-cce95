/* ending_camera: ours, not in CCE
 * The ending scene runs on CCE's framing. */

    .balign 4
    /* == Ultimate: camera == */
    /* Cave: the unreferenced function at 0603C994, after patches/endurance.s. */
camera_ending_select:
    mov.l .L_pool_camera_end_tail_at, r3
    bra camera_cce_view
    nop
camera_end_tail:
    mov.l .L_pool_camera_end_centre_at, r1
    mov.w @r1, r0  /* CCE's projection centre, as cce_view wrote it */
    mov.l .L_pool_camera_end_local_at, r1
    mov.w r0, @r1
    mov.l .L_pool_camera_end_setup_at, r1
    jmp @r1
    nop
    .balign 4
.L_pool_camera_end_tail_at:
    .4byte camera_end_tail
.L_pool_camera_end_centre_at:
    .4byte .L_wpool_06047A06
.L_pool_camera_end_local_at:
    .4byte 0x0601BD2E
.L_pool_camera_end_setup_at:
    .4byte ending_start
    .balign 4
