/* car_in_blocks: CCE's 0604252A-0604256B
 * r0 = the first car in the r5 course blocks from r4 on, or 0. */
    .global car_in_blocks
car_in_blocks:
    mov.l .L_CARS_06042564, r6
    mov.l .L_pool_06042568, r3
    mov.b @r3, r7
    extu.b r7, r7
    tst r7, r7
    bt .L_0604254E
.L_06042536:
    mov.w .L_wpool_06042554, r0
    mov.w @(r0, r6), r2
    sub r4, r2
    extu.w r2, r2
    cmp/ge r5, r2
    bt .L_06042546
    rts
    mov r6, r0
.L_06042546:
    dt r7
    mov.w .L_wpool_06042556, r2
    bf/s .L_06042536
    add r2, r6
.L_0604254E:
    mov #0x0, r0
    rts
    nop
.L_wpool_06042554:
    .2byte 0x0192
.L_wpool_06042556:
    .2byte 0x01D8
    .balign 4
.L_pool_06042558:
    .4byte SHARED_LINK_PLAYER
.L_CAMERAS_0604255C:
    .4byte CAMERAS
.L_pool_06042560:
    .4byte SHARED_MODE
.L_CARS_06042564:
    .4byte CARS
.L_pool_06042568:
    .4byte CARS_PLAYED
