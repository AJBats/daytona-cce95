/* draw_sector_list_two_player: CCE's 0602B100-0602B1BF
 * Draws the list of sectors of the block the camera is over, for one of two views. */
    .global draw_sector_list_two_player
draw_sector_list_two_player:
    sts.l pr, @-r15
    mov.l .L_pool_0602B1A4, r1
    add r10, r1
    mov.l @r1, r2
    mov.l .L_pool_0602B1A8, r1
    add r10, r1
    mov.b @r1, r0
    add #0x1, r0
    and #0x4, r0
    tst r0, r0
    bt/s .L_0602B11A
    mov r2, r0
    add #0x4, r0
.L_0602B11A:
    mov.l @(36, r0), r3
    tst r3, r3
    bt .L_0602B19C
    nop
    mov.l .L_SECTOR_MAP_0602B1AC, r0
    mov.l @r0, r0
    add r0, r3
    mov.w @r3+, r7
    mov.l .L_pool_0602B1B0, r2
    mov #-0x20, r1
    mov.w @(2, r1), r0
    cmp/pl r0
    bt .L_0602B136
    mov.l .L_pool_0602B1B4, r2
.L_0602B136:
    mov.l .L_SECTOR_MAP_0602B1AC, r8
    mov.l @r8, r8
    mov.l @r8, r0
    add r8, r0
    add #0x3, r0
    mov r0, r8
.L_0602B142:
    mov.w @r3+, r0
    mov #0x1, r1
    mov.b r1, @(r0, r2)
    mov #0x30, r5
    mulu.w r5, r0
    sts macl, r5
    add r8, r5
    mov.b @r5, r5
    tst r5, r5
    bt/s .L_0602B170
    nop
    mov.l r2, @-r15
    mov.l r7, @-r15
    mov.l r3, @-r15
    mov.l r8, @-r15
    bsr draw_sector_moved_two_player
    sub r1, r5
    mov.l @r15+, r8
    mov.l @r15+, r3
    mov.l @r15+, r7
    mov.l @r15+, r2
    bra .L_0602B196
    nop
.L_0602B170:
    mov.l r2, @-r15
    mov.l r3, @-r15
    mov.l r7, @-r15
    mov.l r8, @-r15
    shll2 r0
    mov.l .L_pool_0602B1B8, r5
    mov.l @r5, r5
    add r0, r5
    mov.l @r5, r5
    tst r5, r5
    bt/s .L_0602B18E
    nop
    mov.l .L_draw_model_clipped_0602B1BC, r0
    jsr @r0
    nop
.L_0602B18E:
    mov.l @r15+, r8
    mov.l @r15+, r7
    mov.l @r15+, r3
    mov.l @r15+, r2
.L_0602B196:
    dt r7
    bf/s .L_0602B142
    nop
.L_0602B19C:
    lds.l @r15+, pr
    rts
    nop
.L_wpool_0602B1A2:
    .2byte 0x0000
    .balign 4
.L_pool_0602B1A4:
    .4byte 0x00000060
.L_pool_0602B1A8:
    .4byte 0x0000006F
.L_SECTOR_MAP_0602B1AC:
    .4byte SECTOR_MAP
.L_pool_0602B1B0:
    .4byte SECTORS_DRAWN
.L_pool_0602B1B4:
    .4byte SECTORS_DRAWN_2
.L_pool_0602B1B8:
    .4byte COURSE_MODEL_LIST
.L_draw_model_clipped_0602B1BC:
    .4byte draw_model_clipped
