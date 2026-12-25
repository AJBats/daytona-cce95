/* car_sound_stop: CCE's 06039B90-06039BE3
 * Stops a car's sound, with car_sound's exceptions. */
    .global car_sound_stop
car_sound_stop:
    mov.l r14, @-r15
    mov #CAR_PLAYER, r0
    mov r4, r14
    mov.b @(r0, r14), r3
    tst r3, r3
    bt .L_06039BA4
    mov.l .L_TWO_CARS_06039BCC, r1
    mov.b @r1, r2
    tst r2, r2
    bf .L_06039BC6
.L_06039BA4:
    mov.l .L_pool_06039BD0, r3
    mov #0x3, r2
    mov.b @r3, r0
    cmp/ge r2, r0
    bf .L_06039BBC
    mov #CAR_PLAYER, r0
    mov.l .L_pool_06039BD4, r1
    mov.b @(r0, r14), r0
    mov.b @r1, r3
    extu.b r3, r3
    cmp/eq r3, r0
    bf .L_06039BC6
.L_06039BBC:
    mov.l .L_pool_06039BE0, r3
    mov #CAR_PLAYER, r0
    mov.b @(r0, r14), r4
    jmp @r3
    mov.l @r15+, r14
.L_06039BC6:
    rts
    mov.l @r15+, r14
.L_wpool_06039BCA:
    .2byte 0xFFFF
    .balign 4
.L_TWO_CARS_06039BCC:
    .4byte TWO_CARS
.L_pool_06039BD0:
    .4byte SHARED_MODE
.L_pool_06039BD4:
    .4byte SHARED_LINK_PLAYER
.L_MIRRORED_06039BD8:
    .4byte MIRRORED
.L_pool_06039BDC:
    .4byte main_play_sound
.L_pool_06039BE0:
    .4byte main_stop_sound
