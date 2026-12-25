/* load_course_picture: CCE's 0602E80A-0602E8E3
 * Copies the picture of course r4 to VRAM and draws it. */
    .global load_course_picture
load_course_picture:
    exts.b r4, r0
    mov.l r14, @-r15
    cmp/eq #0x0, r0
    mov.l .L_course_picture_map_0602E880, r5
    mov.l r13, @-r15
    sts.l pr, @-r15
    mov.l .L_course_picture_data_0602E884, r13
    mov.l .L_course_picture_size_0602E888, r14
    bt .L_0602E830
    cmp/eq #0x1, r0
    bt .L_0602E84E
    cmp/eq #0x2, r0
    bt .L_0602E8BE
    cmp/eq #0x3, r0
    bt .L_0602E840
    cmp/eq #0x4, r0
    bt .L_0602E8B0
    bra .L_0602E8CC
    nop
.L_0602E830:
    mov.l .L_pool_0602E88C, r3
    mov.l r3, @r13
    mov.l .L_pool_0602E890, r2
    mov.l r2, @r5
    mov.l .L_pool_0602E894, r1
    mov.w @r1, r3
    bra .L_0602E8CC
    mov.w r3, @r14
.L_0602E840:
    mov.l .L_pool_0602E898, r0
    mov.l r0, @r13
    mov.l .L_pool_0602E89C, r3
    mov.l r3, @r5
    mov.l .L_pool_0602E8A0, r1
    bra .L_0602E8C8
    nop
.L_0602E84E:
    mov.l .L_pool_0602E8A4, r0
    mov.l .L_pool_0602E8A8, r3
    mov.l r0, @r13
    mov.l r3, @r5
    mov.l .L_pool_0602E8AC, r1
    bra .L_0602E8C8
    nop
.L_wpool_0602E85C:
    .2byte 0x0090
.L_wpool_0602E85E:
    .2byte 0x00A0
    .balign 4
.L_pool_0602E860:
    .4byte CHARS_TEXT
.L_pool_0602E864:
    .4byte MAP_NBG2
.L_draw_picture_0602E868:
    .4byte draw_picture
.L_pool_0602E86C:
    .4byte SELECT_THREE_SEVEN_NAME_MAP
.L_pool_0602E870:
    .4byte SELECT_DINOSAUR_NAME_MAP
.L_pool_0602E874:
    .4byte SELECT_SEA_SIDE_NAME_MAP
.L_pool_0602E878:
    .4byte SELECT_NATIONAL_NAME_MAP
.L_pool_0602E87C:
    .4byte SELECT_DESERT_NAME_MAP
.L_course_picture_map_0602E880:
    .4byte course_picture_map
.L_course_picture_data_0602E884:
    .4byte course_picture_data
.L_course_picture_size_0602E888:
    .4byte course_picture_size
.L_pool_0602E88C:
    .4byte SELECT_THREE_SEVEN_CHARS
.L_pool_0602E890:
    .4byte SELECT_THREE_SEVEN_MAP
.L_pool_0602E894:
    .4byte SELECT_THREE_SEVEN_SIZE
.L_pool_0602E898:
    .4byte SELECT_NATIONAL_CHARS
.L_pool_0602E89C:
    .4byte SELECT_NATIONAL_MAP
.L_pool_0602E8A0:
    .4byte SELECT_NATIONAL_SIZE
.L_pool_0602E8A4:
    .4byte SELECT_DINOSAUR_CHARS
.L_pool_0602E8A8:
    .4byte SELECT_DINOSAUR_MAP
.L_pool_0602E8AC:
    .4byte SELECT_DINOSAUR_SIZE
.L_0602E8B0:
    mov.l .L_pool_0602E9BC, r0
    mov.l r0, @r13
    mov.l .L_pool_0602E9C0, r3
    mov.l r3, @r5
    mov.l .L_pool_0602E9C4, r1
    bra .L_0602E8C8
    nop
.L_0602E8BE:
    mov.l .L_pool_0602E9C8, r0
    mov.l .L_pool_0602E9CC, r3
    mov.l r0, @r13
    mov.l r3, @r5
    mov.l .L_pool_0602E9D0, r1
.L_0602E8C8:
    mov.w @r1, r2
    mov.w r2, @r14
.L_0602E8CC:
    bsr draw_course_picture
    nop
    mov.w @r14, r6
    extu.w r6, r6
    mov.l .L_pool_0602E9D4, r5
    mov.l .L_copy_bytes_0602E9D8, r3
    jsr @r3
    mov.l @r13, r4
    lds.l @r15+, pr
    mov.l @r15+, r13
    rts
    mov.l @r15+, r14
