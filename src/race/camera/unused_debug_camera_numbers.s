/* unused_debug_camera_numbers: CCE's 0602FEEE-0602FFBF
 * Shows a camera's place and angles as numbers. Nothing calls it. */
    .global unused_debug_camera_numbers
unused_debug_camera_numbers:
    mov.l r14, @-r15
    mov.l r13, @-r15
    mov.l r12, @-r15
    mov.l r11, @-r15
    mov.l r10, @-r15
    sts.l pr, @-r15
    sts.l macl, @-r15
    mov.l .L_TWO_PLAYER_0602FF18, r2
    mov.b @r2, r3
    tst r3, r3
    bf .L_0602FF1C
    bra .L_0602FF2A
    mov #0x18, r12
.L_wpool_0602FF08:
    .2byte 0x3333
.L_wpool_0602FF0A:
    .2byte 0x0600
    .balign 4
.L_sine_0602FF0C:
    .4byte sine
.L_cosine_0602FF10:
    .4byte cosine
.L_debug_sector_count_0602FF14:
    .4byte debug_sector_count
.L_TWO_PLAYER_0602FF18:
    .4byte TWO_PLAYER
.L_0602FF1C:
    mov.l .L_CURRENT_PLAYER_06030068, r3
    mov #0xE, r1
    mov.b @r3, r12
    extu.b r12, r12
    muls.w r1, r12
    sts macl, r12
    add #0xA, r12
.L_0602FF2A:
    mov r12, r5
    mov.l .L_pool_0603006C, r11
    mov.l .L_CAMERA_06030070, r13
    mov.l .L_pool_06030074, r14
    jsr @r14
    mov #0x4, r4
    mov r0, r5
    mov.l @r13, r4
    jsr @r11
    mov.l @r4, r4
    mov r12, r5
    jsr @r14
    mov #0xE, r4
    mov.l @r13, r4
    mov r0, r5
    jsr @r11
    mov.l @(CAM_AT_Y, r4), r4
    mov r12, r5
    jsr @r14
    mov #0x18, r4
    mov r0, r5
    mov.l @r13, r4
    jsr @r11
    mov.l @(CAM_AT_Z, r4), r4
    mov r12, r5
    jsr @r14
    mov #0x22, r4
    mov.l @r13, r4
    mov r0, r5
    jsr @r11
    mov.l @(CAM_OFFSET_Z, r4), r4
    mov.l .L_pool_06030078, r10
    mov r12, r11
    add #0x1, r11
    mov r11, r5
    jsr @r14
    mov #0x4, r4
    mov.l @r13, r4
    mov r0, r5
    mov.w @(CAM_PITCH, r4), r0
    jsr @r10
    mov r0, r4
    mov r11, r5
    jsr @r14
    mov #0xE, r4
    mov.l @r13, r4
    mov r0, r5
    mov.w @(CAM_YAW, r4), r0
    jsr @r10
    mov r0, r4
    mov r11, r5
    jsr @r14
    mov #0x18, r4
    mov.l @r13, r4
    mov r0, r5
    mov.w @(CAM_ROLL, r4), r0
    jsr @r10
    mov r0, r4
    mov r11, r5
    jsr @r14
    mov #0x22, r4
    mov.l @r13, r4
    mov r0, r5
    lds.l @r15+, macl
    mov #0x6C, r0
    mov.l .L_pool_0603007C, r3
    mov.w @(r0, r4), r4
    lds.l @r15+, pr
    extu.w r4, r4
    mov.l @r15+, r10
    mov.l @r15+, r11
    mov.l @r15+, r12
    mov.l @r15+, r13
    jmp @r3
    mov.l @r15+, r14
