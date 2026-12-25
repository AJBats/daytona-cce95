/* sector_map_load: CCE's 06029810-06029997
 * Unpacks the course's map of sectors, and notes in it the course's sector counts and which road
 * parts belong together. */
    .global sector_map_load
sector_map_load:
    mov.l r14, @-r15
    mov.l r13, @-r15
    mov.l r11, @-r15
    mov.l r10, @-r15
    mov.l r9, @-r15
    sts.l pr, @-r15
    mov.l .L_SECTOR_MAP_06029924, r3
    mov.l .L_pool_06029928, r2
    jsr @r2
    mov.l r5, @r3
    mov.l .L_COURSE_0602992C, r13
    mov.b @r13, r4
    mov.l .L_pool_06029930, r3
    extu.b r4, r4
    mov.l .L_pool_06029934, r1
    shll r4
    mov.l .L_pool_06029938, r6
    shll r4
    add r3, r4
    mov.w @r4, r2
    mov.w r2, @r1
    mov.w @(2, r4), r0
    mov.l .L_pool_0602993C, r4
    mov.w r0, @r6
    mov.b @r13, r2
    extu.b r2, r2
    mov.l .L_pool_06029940, r0
    shll r2
    mov.w @(r0, r2), r3
    mov.w r3, @r4
    mov.b @r13, r0
    extu.b r0, r0
    mov.l .L_pool_06029944, r2
    shll r0
    mov.l .L_pool_06029948, r3
    mov.w @(r0, r2), r0
    mov.w r0, @(2, r4)
    mov.b @r13, r14
    extu.b r14, r14
    shll2 r14
    shll r14
    add r3, r14
    mov.l .L_pool_0602994C, r2
    mov r2, r1
    mov.l @(8, r1), r4
    add r2, r4
    mov.w @r14, r0
    tst r0, r0
    bt/s .L_060298CA
    mov #0x0, r1
    mov.l .L_pool_06029950, r9
    mov #0x4, r10
    mov r1, r5
    mov r1, r7
.L_0602987C:
    extu.w r7, r0
    bra .L_06029892
    mov.b @(r0, r9), r11
.L_06029882:
    add #0x1, r5
    mov.b @r4, r1
    extu.b r1, r1
    shll2 r1
    shll2 r1
    or r11, r1
    mov.b r1, @r4
    add #0x2C, r4
.L_06029892:
    extu.w r5, r3
    mov.w @r14, r2
    extu.w r2, r2
    cmp/gt r2, r3
    bf .L_06029882
    add #0x1, r7
    extu.w r7, r2
    cmp/ge r10, r2
    bf/s .L_0602987C
    add #0x2, r14
    extu.w r7, r0
    bra .L_060298BC
    mov.b @(r0, r9), r14
.L_060298AC:
    mov.b @r4, r7
    add #0x1, r5
    extu.b r7, r7
    shll2 r7
    shll2 r7
    or r14, r7
    mov.b r7, @r4
    add #0x2C, r4
.L_060298BC:
    mov.w @r6, r2
    extu.w r5, r3
    extu.w r2, r2
    cmp/gt r2, r3
    bf .L_060298AC
    bra .L_060298E6
    nop
.L_060298CA:
    bra .L_060298DC
    mov r1, r5
.L_060298CE:
    add #0x1, r5
    mov.b @r4, r2
    extu.b r2, r2
    shll2 r2
    shll2 r2
    mov.b r2, @r4
    add #0x2C, r4
.L_060298DC:
    mov.w @r6, r2
    extu.w r5, r3
    extu.w r2, r2
    cmp/ge r2, r3
    bf .L_060298CE
.L_060298E6:
    mov.b @r13, r0
    extu.b r0, r0
    cmp/eq #0x2, r0
    bf .L_06029914
    mov #0x1, r5
    mov.w .L_wpool_06029922, r0
    mov.l .L_pool_06029954, r3
    mov r3, r2
    add #-0x3, r2
    mov.l @r2, r4
    add r3, r4
    mov.b r5, @(r0, r4)
    add #0x30, r0
    mov.b r5, @(r0, r4)
    add #0x30, r0
    mov.b r5, @(r0, r4)
    mov #0x2, r5
    add #0x30, r0
    mov.b r5, @(r0, r4)
    add #0x30, r0
    mov.b r5, @(r0, r4)
    add #0x30, r0
    mov.b r5, @(r0, r4)
.L_06029914:
    lds.l @r15+, pr
    mov.l @r15+, r9
    mov.l @r15+, r10
    mov.l @r15+, r11
    mov.l @r15+, r13
    rts
    mov.l @r15+, r14
.L_wpool_06029922:
    .2byte 0x3000
    .balign 4
.L_SECTOR_MAP_06029924:
    .4byte SECTOR_MAP
.L_pool_06029928:
    .4byte main_load_file
.L_COURSE_0602992C:
    .4byte COURSE
.L_pool_06029930:
    .4byte DAT_0604ED20
.L_pool_06029934:
    .4byte SECTOR_MASK
.L_pool_06029938:
    .4byte SECTOR_MAX
.L_pool_0602993C:
    .4byte COURSE_ORIGIN
.L_pool_06029940:
    .4byte DAT_0604ED62
.L_pool_06029944:
    .4byte DAT_0604ED6C
.L_pool_06029948:
    .4byte DAT_0604ED34
.L_pool_0602994C:
    .4byte SECTOR_MAP_FILE
.L_pool_06029950:
    .4byte DAT_0604ED5C
.L_pool_06029954:
    .4byte SECTOR_MAP_FILE + 0x3
.L_wpool_06029958:
DAT_06029958:
    .4byte COURSE_MODELS
.L_wpool_0602995C:
    .4byte COURSE_MODEL_C1
.L_wpool_06029960:
    .4byte COURSE_MODEL_184
    .balign 4
.L_pool_06029964:
    .4byte COURSE_MODEL_28D
.L_wpool_06029968:
    .4byte COURSE_MODEL_32A
.L_wpool_0602996C:
    .4byte COURSE_MODELS
.L_wpool_06029970:
    .4byte COURSE_MODEL_C1
.L_wpool_06029974:
    .4byte COURSE_MODEL_C1
.L_wpool_06029978:
    .4byte COURSE_MODEL_3AD
.L_wpool_0602997C:
    .4byte COURSE_MODEL_459
.L_wpool_06029980:
    .4byte COURSE_MODEL_4DF
.L_wpool_06029984:
    .4byte COURSE_MODEL_5E8
.L_wpool_06029988:
    .4byte COURSE_MODEL_685
.L_wpool_0602998C:
    .4byte COURSE_MODELS
.L_wpool_06029990:
    .4byte COURSE_MODEL_C1
.L_wpool_06029994:
    .4byte COURSE_MODEL_C1
