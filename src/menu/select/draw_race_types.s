/* draw_race_types: CCE's 0602C2C4-0602C4A7
 * Draws the race types and the laps of the course, with r4 lit. */
    .global draw_race_types
draw_race_types:
    mov.l r14, @-r15
    mov #0x4, r2
    mov.w .L_wpool_0602C3B2, r3
    mov #0x22, r1
    mov.l r13, @-r15
    mov #0x15, r7
    mov.l r12, @-r15
    mov #0x31, r6
    mov.l .L_pool_0602C3C4, r13
    mov.l r11, @-r15
    mov.l r10, @-r15
    mov.l r9, @-r15
    mov.l r8, @-r15
    sts.l pr, @-r15
    mov.l .L_draw_picture_0602C3BC, r10
    add #-0x10, r15
    mov.l .L_pool_0602C3C0, r11
    mov.b r4, @r15
    mov.l r3, @-r15
    mov.l r11, @-r15
    mov.l r2, @-r15
    mov.l r1, @-r15
    mov.l .L_pool_0602C3C8, r4
    jsr @r10
    mov r13, r5
    add #0x10, r15
    mov.w .L_wpool_0602C3B4, r7
    mov #0x3, r9
    mov.l .L_menu_state_0602C3D0, r3
    mov r15, r14
    mov.l .L_pool_0602C3CC, r8
    mov r7, r4
    mov.b @r3, r6
    add #0x8, r14
    add #-0x10, r4
    mov r14, r5
    mov r14, r12
    mov r6, r0
    cmp/eq #0xB, r0
    bf/s .L_0602C382
    add #0x6, r12
    cmp/hs r12, r5
    bt .L_0602C32A
.L_0602C31A:
    mov.w r4, @r5
    add #0x2, r5
    mov.w r4, @r5
    add #0x2, r5
    mov.w r4, @r5
    add #0x2, r5
    cmp/hs r12, r5
    bf .L_0602C31A
.L_0602C32A:
    mov r14, r3
    mov.b @r15, r0
    mov #0x9, r1
    shll r0
    mov #0x3E, r6
    mov.w r7, @(r0, r14)
    mov r13, r5
    mov.l r3, @r15
    mov #0x1C, r7
    mov.w @r3, r2
    extu.w r2, r2
    mov.l r2, @-r15
    mov.l r11, @-r15
    mov.l r9, @-r15
    mov.l r1, @-r15
    jsr @r10
    mov r8, r4
    mov.l @(16, r15), r3
    mov r13, r7
    mov.l .L_DAT_0603F600_0602C3D8, r0
    mov #0x1C, r6
    mov.w @r3, r2
    mov #0x38, r5
    mov.l .L_pool_0602C3D4, r3
    extu.w r2, r2
    mov.l r2, @-r15
    mov.b @r3, r4
    mov.l .L_draw_number_0602C3DC, r2
    jsr @r2
    mov.b @(r0, r4), r4
    mov #0xF, r3
    mov.l .L_pool_0602C3E0, r4
    mov #0x23, r7
    mov.w @(2, r14), r0
    mov #0x38, r6
    extu.w r0, r0
    mov.l r0, @-r15
    mov.l r11, @-r15
    mov.l r9, @-r15
    mov.l r3, @-r15
    jsr @r10
    mov r13, r5
    bra .L_0602C494
    add #0x24, r15
.L_0602C382:
    mov r6, r0
    cmp/eq #0xD, r0
    bf .L_0602C3E8
    mov.l .L_pool_0602C3E4, r2
    mov.b @r2, r0
    cmp/eq #0x1, r0
    bf .L_0602C3E8
    mov r5, r4
    cmp/hs r12, r4
    mov.w .L_wpool_0602C3B6, r5
    bt .L_0602C3A8
.L_0602C398:
    mov.w r5, @r4
    add #0x2, r4
    mov.w r5, @r4
    add #0x2, r4
    mov.w r5, @r4
    add #0x2, r4
    cmp/hs r12, r4
    bf .L_0602C398
.L_0602C3A8:
    mov.b @r15, r0
    shll r0
    mov.w .L_wpool_0602C3B8, r3
    bra .L_0602C402
    mov.w r3, @(r0, r14)
.L_wpool_0602C3B2:
    .2byte 0x00B0
.L_wpool_0602C3B4:
    .2byte 0x00A0
.L_wpool_0602C3B6:
    .2byte 0x00C0
.L_wpool_0602C3B8:
    .2byte 0x00D0
    .2byte 0xFFFF
    .balign 4
.L_draw_picture_0602C3BC:
    .4byte draw_picture
.L_pool_0602C3C0:
    .4byte CHARS_TEXT
.L_pool_0602C3C4:
    .4byte MAP_NBG2
.L_pool_0602C3C8:
    .4byte SELECT_SELECT_LAPS_MAP
.L_pool_0602C3CC:
    .4byte SELECT_LAPS_MAP
.L_menu_state_0602C3D0:
    .4byte menu_state
.L_pool_0602C3D4:
    .4byte SHARED_COURSE
.L_DAT_0603F600_0602C3D8:
    .4byte DAT_0603F600
.L_draw_number_0602C3DC:
    .4byte draw_number
.L_pool_0602C3E0:
    .4byte SELECT_FREE_RUN_MAP
.L_pool_0602C3E4:
    .4byte SHARED_MENU_PLAYER
.L_0602C3E8:
    cmp/hs r12, r5
    bt .L_0602C3FC
.L_0602C3EC:
    mov.w r4, @r5
    add #0x2, r5
    mov.w r4, @r5
    add #0x2, r5
    mov.w r4, @r5
    add #0x2, r5
    cmp/hs r12, r5
    bf .L_0602C3EC
.L_0602C3FC:
    mov.b @r15, r0
    shll r0
    mov.w r7, @(r0, r14)
.L_0602C402:
    mov r14, r3
    mov.l r3, @(4, r15)
    mov #0x9, r1
    mov.w @r3, r2
    mov #0x1C, r7
    extu.w r2, r2
    mov #0x3E, r6
    mov.l r2, @-r15
    mov r13, r5
    mov.l r11, @-r15
    mov.l r9, @-r15
    mov.l r1, @-r15
    jsr @r10
    mov r8, r4
    mov r13, r7
    mov.l .L_DAT_0603F600_0602C4E0, r4
    mov #0x1C, r6
    mov.l @(20, r15), r3
    mov #0x38, r5
    mov.w @r3, r2
    extu.w r2, r2
    mov.l r2, @-r15
    mov.l r4, @(20, r15)
    mov.l .L_pool_0602C4E4, r2
    mov.b @r2, r3
    add r3, r4
    mov.b @(5, r4), r0
    mov.l .L_draw_number_0602C4E8, r3
    jsr @r3
    mov r0, r4
    mov r14, r2
    add #0x2, r2
    mov #0x9, r1
    mov.l r2, @(24, r15)
    mov #0x23, r7
    mov.w @r2, r3
    mov #0x3E, r6
    extu.w r3, r3
    mov r13, r5
    mov.l r3, @-r15
    mov.l r11, @-r15
    mov.l r9, @-r15
    mov.l r1, @-r15
    jsr @r10
    mov r8, r4
    mov.l @(40, r15), r3
    mov r13, r7
    mov.l .L_draw_number_0602C4E8, r1
    mov #0x23, r6
    mov.w @r3, r2
    mov #0x38, r5
    mov.l .L_pool_0602C4E4, r3
    extu.w r2, r2
    mov.l r2, @-r15
    mov.b @r3, r4
    mov.l @(40, r15), r2
    add r2, r4
    mov.b @(10, r4), r0
    jsr @r1
    mov r0, r4
    mov #0x10, r3
    mov.l .L_pool_0602C4EC, r4
    mov #0x2A, r7
    mov.w @(4, r14), r0
    mov #0x38, r6
    extu.w r0, r0
    mov.l r0, @-r15
    mov.l r11, @-r15
    mov.l r9, @-r15
    mov.l r3, @-r15
    jsr @r10
    mov r13, r5
    add #0x38, r15
.L_0602C494:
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
