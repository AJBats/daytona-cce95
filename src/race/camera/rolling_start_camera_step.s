/* rolling_start_camera_step: CCE's 06030488-0603048F
 * The camera's script for the rolling start. */
    .global rolling_start_camera_step
rolling_start_camera_step:
    mov.l .L_pool_060304F0, r5
    mov.l .L_pool_060304EC, r4
    bra camera_script_step
    nop
