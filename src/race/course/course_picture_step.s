/* course_picture_step: CCE's 060416F2-0604177B
 * Changes one picture of courses 1 to 4 every second tick, through six. */
    .global course_picture_step
course_picture_step:
    mov #0x1, r2
    mov.l .L_pool_06041760, r3
    mov.b @r3, r4
    extu.b r4, r4
    tst r4, r2
    bt .L_06041728
    mov r4, r5
    mov.l .L_pool_06041764, r1
    shar r5
    mov.l .L_pool_06041768, r0
    mov r5, r4
    mov.l @r1, r2
    shll r4
    mov.l .L_pool_06041770, r1
    mov.w @(r0, r4), r0
    mov.w r0, @(4, r2)
    mov.l .L_pool_0604176C, r2
    mov.b @r1, r0
    cmp/eq #0x2, r0
    bt/s .L_06041722
    mov.l @r2, r3
    mov.l .L_pool_06041774, r0
    bra .L_06041724
    nop
.L_06041722:
    mov.l .L_pool_06041778, r0
.L_06041724:
    mov.w @(r0, r4), r0
    mov.w r0, @(4, r3)
.L_06041728:
    rts
    nop
.L_wpool_0604172C:
    .2byte 0x02D0
.L_wpool_0604172E:
    .2byte 0x01C0
.L_wpool_06041730:
    .2byte 0x0168
.L_wpool_06041732:
    .2byte 0xFFFF
    .balign 4
.L_course_2_animals_setup_06041734:
    .4byte course_2_animals_setup
.L_pool_06041738:
    .4byte STATUE
.L_pool_0604173C:
    .4byte DAT_06050C54
.L_pool_06041740:
    .4byte OBJECT_MODEL_21
.L_pool_06041744:
    .4byte COURSE_3_BIRDS
.L_pool_06041748:
    .4byte DAT_06050C6C
.L_pool_0604174C:
    .4byte BIG_WHEEL
.L_pool_06041750:
    .4byte DAT_06050C60
.L_pool_06041754:
    .4byte OBJECT_MODEL_2F
.L_loose_things_setup_06041758:
    .4byte loose_things_setup
.L_pool_0604175C:
    .4byte COURSE_3_BIRD_TICKS
.L_pool_06041760:
    .4byte COURSE_PICTURE_TICKS
.L_pool_06041764:
    .4byte COURSE_MODEL_153
.L_pool_06041768:
    .4byte COURSE_PICTURES
.L_pool_0604176C:
    .4byte COURSE_MODEL_15E
.L_pool_06041770:
    .4byte WIN_PICTURE
.L_pool_06041774:
    .4byte WIN_PICTURES
.L_pool_06041778:
    .4byte WIN_PICTURES_2
