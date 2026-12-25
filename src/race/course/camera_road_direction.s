/* camera_road_direction: CCE's 0602A958-0602A9EF
 * Which way the camera looks along the road, in eighths of a turn, and whether sectors are drawn
 * forward or backward. */
    .global camera_road_direction
camera_road_direction:
    sts.l pr, @-r15
    mov.l .L_pool_0602A9CC, r1
    add r10, r1
    mov.l @r1, r5
    neg r5, r5
    mov.l .L_pool_0602A9D0, r1
    add r10, r1
    mov.l @r1, r4
    mov.l .L_atan2_0602A9D4, r0
    jsr @r0
    nop
    mov.l .L_pool_0602A9D8, r1
    add r10, r1
    mov.w r0, @r1
    mov.l .L_pool_0602A9DC, r1
    mov.w r0, @r1
    mov r0, r2
    mov r10, r1
    mov.w @(14, r1), r0
    sub r0, r2
    shlr8 r2
    mov #0x20, r0
    add r2, r0
    and #0xFF, r0
    shlr2 r0
    shlr2 r0
    shlr r0
    mov.l .L_pool_0602A9E0, r1
    add r10, r1
    mov.b r0, @r1
    mov.l r0, @-r15
    add #0x1, r0
    and #0x4, r0
    tst r0, r0
    bt/s .L_0602A9A2
    mov #0x1, r5
    mov #-0x1, r5
.L_0602A9A2:
    mov #-0x20, r1
    mov.w @(2, r1), r0
    cmp/pl r0
    mov.l .L_pool_0602A9E4, r0
    bt .L_0602A9AE
    add #0x1, r0
.L_0602A9AE:
    mov.b r5, @r0
    mov.l @r15+, r0
    shlr r0
    cmp/eq #0x3, r0
    bf/s .L_0602A9BC
    nop
    mov #0x1, r0
.L_0602A9BC:
    mov.l .L_pool_0602A9E8, r1
    mov.b r0, @r1
    mov.l .L_pool_0602A9EC, r1
    add r10, r1
    mov.b r0, @r1
    lds.l @r15+, pr
    rts
    nop
    .balign 4
.L_pool_0602A9CC:
    .4byte 0x00000058
.L_pool_0602A9D0:
    .4byte 0x0000005C
.L_atan2_0602A9D4:
    .4byte atan2
.L_pool_0602A9D8:
    .4byte 0x00000056
.L_pool_0602A9DC:
    .4byte VIEW_ROAD_DIRECTION
.L_pool_0602A9E0:
    .4byte 0x0000006F
.L_pool_0602A9E4:
    .4byte SECTOR_STEP
.L_pool_0602A9E8:
    .4byte VIEW_ALONG_ROAD
.L_pool_0602A9EC:
    .4byte 0x0000006E
