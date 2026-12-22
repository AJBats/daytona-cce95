/* pit_camera_low: CCE's 0603072A-06030741
 * Starts a camera script from the middle of the car, 1.6 units up. */
    .global pit_camera_low
pit_camera_low:
    sts.l pr, @-r15
    bsr camera_script_reset
    nop
    mov.l .L_CAMERA_06030784, r4
    mov #0x0, r3
    mov.l @r4, r2
    mov.l r3, @(CAM_OFFSET_X, r2)
    mov.l @r4, r2
    mov.l .L_pool_06030788, r3
    lds.l @r15+, pr
    rts
    mov.l r3, @(CAM_OFFSET_Y, r2)
