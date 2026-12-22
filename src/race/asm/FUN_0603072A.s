/* FUN_0603072A: CCE's 0603072A-06030741 */
    .global FUN_0603072A
FUN_0603072A:
    sts.l pr, @-r15
    bsr FUN_06030824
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
