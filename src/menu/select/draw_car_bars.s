/* draw_car_bars: CCE's 0603016C-0603027B
 * Draws three rows of blocks per player, as many as the table 0603F62C says for the car. What the
 * rows measure is not in the code. */
    .global draw_car_bars
draw_car_bars:
    mov.l r14, @-r15
    mov.l r13, @-r15
    mov.l r12, @-r15
    mov.l r11, @-r15
    mov.l r10, @-r15
    mov.l r9, @-r15
    mov.l r8, @-r15
    sts.l pr, @-r15
    add #-0x10, r15
    bsr clear_car_bars
    nop
    mov #0x0, r11
    mov.l .L_menu_state_060302E8, r2
    mov.b @r2, r0
    cmp/eq #0xC, r0
    bt/s .L_06030194
    mov r0, r4
    mov r4, r0
    cmp/eq #0xD, r0
    bf .L_0603019C
.L_06030194:
    mov r11, r0
    mov.b r0, @(12, r15)
    bra .L_060301A0
    nop
.L_0603019C:
    mov #0x9, r0
    mov.b r0, @(12, r15)
.L_060301A0:
    mov.l .L_pool_060302EC, r4
    mov #0x60, r10
    mov.l .L_pool_060302D8, r8
    mov #0x3, r14
    mov.l .L_pool_060302E0, r9
    mov r11, r13
    mov r4, r3
    add #0x1, r3
    mov.l r3, @(8, r15)
    mov.l r4, @(4, r15)
.L_060301B4:
    mov r13, r3
    mov r13, r2
    shll r3
    shll2 r2
    add r2, r3
    add #0x27, r3
    mov.l r3, @r15
    bra .L_060301EC
    mov r11, r12
.L_060301C6:
    mov r12, r6
    mov.l .L_pool_060302F0, r4
    mov r12, r3
    mov.l r10, @-r15
    mov #0x1C, r0
    mov.l r8, @-r15
    shll r6
    mov.l r14, @-r15
    add r3, r6
    mov.l r14, @-r15
    mov.l @(16, r15), r7
    mov.b @(r0, r15), r0
    add r0, r6
    mov.l .L_draw_picture_060302F4, r3
    add #0x4, r6
    jsr @r3
    mov r9, r5
    add #0x10, r15
    add #0x1, r12
.L_060301EC:
    mov.l @(4, r15), r0
    mov.b @r0, r0
    mov.l .L_DAT_0603F62C_060302F8, r2
    mov r0, r3
    shll r0
    add r3, r0
    exts.b r0, r0
    add r0, r2
    add r13, r2
    mov.b @r2, r3
    extu.b r3, r3
    cmp/ge r3, r12
    bf .L_060301C6
    mov.l .L_menu_state_060302E8, r3
    mov.b @r3, r0
    cmp/eq #0xC, r0
    bt/s .L_06030216
    mov r0, r4
    mov r4, r0
    cmp/eq #0xD, r0
    bf .L_06030262
.L_06030216:
    mov r13, r3
    mov r13, r2
    shll r3
    shll2 r2
    add r2, r3
    add #0x27, r3
    mov.l r3, @r15
    bra .L_06030248
    mov r11, r12
.L_06030228:
    mov.l r10, @-r15
    mov r12, r6
    mov.l .L_pool_060302F0, r4
    mov r12, r3
    mov.l .L_draw_picture_060302F4, r2
    shll r6
    mov.l r8, @-r15
    add r3, r6
    mov.l r14, @-r15
    add #0x15, r6
    mov.l r14, @-r15
    mov.l @(16, r15), r7
    jsr @r2
    mov r9, r5
    add #0x10, r15
    add #0x1, r12
.L_06030248:
    mov.l @(8, r15), r0
    mov.b @r0, r0
    mov.l .L_DAT_0603F62C_060302F8, r2
    mov r0, r3
    shll r0
    add r3, r0
    exts.b r0, r0
    add r0, r2
    add r13, r2
    mov.b @r2, r3
    extu.b r3, r3
    cmp/ge r3, r12
    bf .L_06030228
.L_06030262:
    add #0x1, r13
    cmp/ge r14, r13
    bf .L_060301B4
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
