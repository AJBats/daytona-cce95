/* pit_camera_stop_step: CCE's 060307A0-06030823
 * The camera's script for the pit stop itself, moved up near its end. */
    .global pit_camera_stop_step
pit_camera_stop_step:
    sts.l pr, @-r15
    mov.l .L_COURSE_06030860, r3
    mov.b @r3, r0
    extu.b r0, r0
    cmp/eq #0x0, r0
    bt .L_060307C0
    cmp/eq #0x1, r0
    bt .L_060307C0
    cmp/eq #0x2, r0
    bt .L_060307C8
    cmp/eq #0x3, r0
    bt .L_060307C8
    cmp/eq #0x4, r0
    bt .L_060307C0
    bra .L_060307D0
    nop
.L_060307C0:
    mov.l .L_pool_06030864, r5
    mov.l .L_pool_06030868, r4
    bra .L_060307CC
    nop
.L_060307C8:
    mov.l .L_pool_0603086C, r5
    mov.l .L_pool_06030870, r4
.L_060307CC:
    bsr camera_script_step
    nop
.L_060307D0:
    mov.l .L_CAMERA_06030874, r5
    mov #CAM_SCRIPT_KEY, r0
    mov.l .L_pool_06030878, r3
    mov.l @r5, r4
    mov.w @r3, r1
    mov.w @(r0, r4), r2
    add #-0x2, r1
    cmp/ge r1, r2
    bt .L_06030802
    mov.l @(CAM_OFFSET_Y, r4), r1
    tst r1, r1
    bt .L_0603081E
    mov.w .L_wpool_0603085A, r2
    mov.l @(CAM_OFFSET_Y, r4), r1
    add r2, r1
    mov.l r1, @(CAM_OFFSET_Y, r4)
    mov.l @r5, r3
    mov.l @(CAM_OFFSET_Y, r3), r1
    cmp/pl r1
    bf .L_0603081E
    mov.l @r5, r3
    mov #0x0, r1
    mov.l r1, @(CAM_OFFSET_Y, r3)
    bra .L_0603081E
    nop
.L_06030802:
    mov.l .L_pool_0603087C, r6
    mov.l @(CAM_OFFSET_Y, r4), r2
    cmp/eq r6, r2
    bt .L_0603081E
    mov.w .L_wpool_0603085C, r2
    mov.l @(CAM_OFFSET_Y, r4), r1
    sub r2, r1
    mov.l r1, @(CAM_OFFSET_Y, r4)
    mov.l @r5, r3
    mov.l @(CAM_OFFSET_Y, r3), r1
    cmp/ge r6, r1
    bt .L_0603081E
    mov.l @r5, r3
    mov.l r6, @(CAM_OFFSET_Y, r3)
.L_0603081E:
    lds.l @r15+, pr
    rts
    nop
