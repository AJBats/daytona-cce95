/* draw_gearboxes: CCE's 0602FAE6-0602FCAD
 * Draws the two gearbox choices (002FC3A7 + player) beside player r4's car, the chosen one lit. */
    .global draw_gearboxes
    /* == Ultimate: car_pictures == */
draw_gearboxes:
    mov.l .L_pool_0602FAEC, r0  /* was its first five steps, done there */
    jmp @r0
    nop
    .balign 4
.L_pool_0602FAEC:
    .4byte SELECT_OUR_CODE_GEARBOXES
    /* draw_gearboxes after its first steps, which tools/car_pictures.py's code has done. */
    .global draw_gearboxes_rest
draw_gearboxes_rest:
    mov.l .L_secret_cars_open_0602FD38, r3
    mov.l r10, @-r15
    mov.l r9, @-r15
    mov.l r8, @-r15
    sts.l pr, @-r15
    add #-0x10, r15
    mov.l .L_pool_0602FD34, r9
    mov.b @r3, r5
    mov.l .L_DAT_0603F61C_0602FD3C, r2
    mov r9, r0
    mov.b @(r0, r12), r3
    extu.b r5, r1
    extu.b r5, r7
    shll2 r7
    add #0x7, r1
    mov #0x0, r0
    cmp/gt r1, r0
    addc r0, r1
    shar r1
    cmp/ge r1, r3
    bt/s .L_0602FB20
    add r2, r7
    bra .L_0602FB26
    mov.l @r7, r6
.L_0602FB20:
    mov.l @r7, r6
    mov.l .L_pool_0602FD40, r3
    add r3, r6
.L_0602FB26:
    mov r15, r14
    mov.l .L_pool_0602FD44, r7
    exts.b r4, r4
    mov.l r4, @(4, r15)
    add r12, r7
    add #0xC, r14
    mov r14, r5
    mov r4, r1
    tst r1, r1
    bf/s .L_0602FB6A
    add #0x2, r5
    mov.b @r7, r3
    tst r3, r3
    bf/s .L_0602FB4C
    mov #0x10, r4
    mov #0x20, r2
    mov.w r2, @r5
    bra .L_0602FB52
    mov.w r4, @r14
.L_0602FB4C:
    mov.w r4, @r5
    mov #0x20, r2
    mov.w r2, @r14
.L_0602FB52:
    mov.l .L_menu_state_0602FD48, r3
    mov.b @r3, r0
    cmp/eq #0xC, r0
    bt/s .L_0602FB62
    mov r0, r4
    mov r4, r0
    cmp/eq #0xD, r0
    bf .L_0602FB66
.L_0602FB62:
    bra .L_0602FB82
    mov #0x32, r5
.L_0602FB66:
    bra .L_0602FB82
    mov #0x4D, r5
.L_0602FB6A:
    mov.b @r7, r3
    tst r3, r3
    bf/s .L_0602FB7A
    mov #0x30, r4
    mov #0x40, r2
    mov.w r2, @r5
    bra .L_0602FB80
    mov.w r4, @r14
.L_0602FB7A:
    mov #0x40, r2
    mov.w r4, @r5
    mov.w r2, @r14
.L_0602FB80:
    mov #0x4C, r5
.L_0602FB82:
    mov #0x3, r10
    mov.l .L_pool_0602FD4C, r11
    mov r14, r3
    mov.l .L_pool_0602FD54, r4
    extu.w r5, r5
    mov.l .L_menu_state_0602FD48, r2
    mov.l .L_draw_picture_0602FD50, r13
    mov.l r3, @(8, r15)
    mov.l r5, @r15
    mov.b @r2, r0
    cmp/eq #0xD, r0
    bf/s .L_0602FC4A
    extu.w r6, r8
    mov.l .L_pool_0602FD58, r1
    mov.b @r1, r0
    mov.l @(4, r15), r3
    cmp/eq r3, r0
    bf .L_0602FBF4
    mov r12, r7
    mov.l @(8, r15), r3
    add r9, r7
    mov.l .L_pool_0602FD5C, r0
    mov.w @r3, r3
    extu.w r3, r3
    mov.l r3, @-r15
    mov.l r0, @-r15
    mov #0x5, r3
    mov.l r10, @-r15
    mov.l r3, @-r15
    mov.l r7, @(20, r15)
    mov.b @r7, r7
    mov.l @(16, r15), r6
    mov r7, r2
    shll r7
    add r2, r7
    add r8, r7
    jsr @r13
    mov r11, r5
    mov #0x5, r2
    mov.l .L_pool_0602FD60, r4
    mov.w @(2, r14), r0
    mov.l .L_pool_0602FD5C, r3
    extu.w r0, r0
    mov.l r0, @-r15
    mov.l r3, @-r15
    mov.l r10, @-r15
    mov.l r2, @-r15
    mov.l @(36, r15), r7
    mov.b @r7, r7
    mov.l @(32, r15), r6
    mov r7, r1
    shll r7
    add r1, r7
    add r8, r7
    add #0x3, r7
    bra .L_0602FC42
    mov r11, r5
.L_0602FBF4:
    mov.l @(8, r15), r0
    mov r12, r7
    mov.l .L_pool_0602FD68, r4
    add r9, r7
    mov.w @r0, r3
    extu.w r3, r3
    mov.l r3, @-r15
    mov #0x5, r3
    mov.l .L_pool_0602FD64, r0
    mov.l r0, @-r15
    mov.l r10, @-r15
    mov.l r3, @-r15
    mov.l r7, @(20, r15)
    mov.b @r7, r7
    mov.l @(16, r15), r6
    mov r7, r2
    shll r7
    add r2, r7
    add r8, r7
    jsr @r13
    mov r11, r5
    mov #0x5, r2
    mov.l .L_pool_0602FD6C, r4
    mov r11, r5
    mov.w @(2, r14), r0
    extu.w r0, r0
    mov.l r0, @-r15
    mov.l .L_pool_0602FD64, r3
    mov.l r3, @-r15
    mov.l r10, @-r15
    mov.l r2, @-r15
    mov.l @(36, r15), r7
    mov.l @(32, r15), r6
    mov.b @r7, r7
    mov r7, r1
    shll r7
    add r1, r7
    add r8, r7
    add #0x3, r7
.L_0602FC42:
    jsr @r13
    nop
    bra .L_0602FC9A
    add #0x20, r15
.L_0602FC4A:
    mov #0x5, r3
    mov.l @(8, r15), r1
    mov r12, r7
    mov.l .L_pool_0602FD5C, r0
    add r9, r7
    mov.w @r1, r1
    extu.w r1, r1
    mov.l r1, @-r15
    mov.l r0, @-r15
    mov.l r10, @-r15
    mov.l r3, @-r15
    mov.l r7, @(20, r15)
    mov.b @r7, r7
    mov.l @(16, r15), r6
    mov r7, r2
    shll r7
    add r2, r7
    add r8, r7
    jsr @r13
    mov r11, r5
    mov #0x5, r2
    mov.l .L_pool_0602FD60, r4
    mov.w @(2, r14), r0
    mov.l .L_pool_0602FD5C, r3
    extu.w r0, r0
    mov.l r0, @-r15
    mov.l r3, @-r15
    mov.l r10, @-r15
    mov.l r2, @-r15
    mov.l @(36, r15), r7
    mov.b @r7, r7
    mov.l @(32, r15), r6
    mov r7, r1
    shll r7
    add r1, r7
    add r8, r7
    add #0x3, r7
    jsr @r13
    mov r11, r5
    add #0x20, r15
.L_0602FC9A:
    add #0x10, r15
    lds.l @r15+, pr
    mov.l @r15+, r8
    mov.l @r15+, r9
    mov.l @r15+, r10
    mov.l @r15+, r11
    mov.l @r15+, r12
    mov.l @r15+, r13
    rts
    mov.l @r15+, r14
