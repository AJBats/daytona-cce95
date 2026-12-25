/* result_setup: CCE's 06028FAC-06029337
 * Sets VDP2 up and loads the pages' pictures, colours, the course's name and the two cars. */

/* Ultimate, result2p_pictures:
 * The two-player result's pictures of cars raced on DUSA's body are ours, in the livery of the
 * gearbox each raced with (docs/car_select.md, "The name entry's pictures").
 *
 * The result (RESULT2P.BIN, one file at 06028000) sets its screen up in
 * one routine: it copies player 1's picture's chars to VRAM 0x4C80 and
 * player 2's to 0xB080, then draws both maps on NBG0, each picture found
 * in a table at 0608C344 (chars, map, 32 x 12, the chars' size) by the
 * player's car (002FC230, 002FC231). Its call to set NBG0's scroll first
 * (06029064, to 06029DE4) now calls the code in RESULT2P.BIN's tail
 * (tools/name_pictures.py), which reads the picture of each car on DUSA's
 * body and gives that player an entry of its own (11 for player 1, 12 for
 * player 2) in a copy of the table, after CCE's eleven; the routine reads
 * the table and the cars through the copy and through the code's copies
 * of the car bytes. Each literal here is its value's only use.
 */

    .global result_setup
result_setup:
    mov.l r14, @-r15
    mov.l r13, @-r15
    mov.l r12, @-r15
    mov.l r11, @-r15
    mov.l r10, @-r15
    mov.l r9, @-r15
    mov.l r8, @-r15
    sts.l pr, @-r15
    mov.w .L_wpool_060290B6, r1
    add #-0x8, r15
    mov.l .L_pool_060290D0, r0
    bsr clear_cars_map
    mov.w r1, @r0
    mov #0x10, r13
    mov.l .L_pool_060290DC, r1
    mov #0x20, r5
    mov.l .L_pool_060290E4, r0
    mov.w .L_wpool_060290B8, r2
    mov.l .L_pool_060290D4, r3
    mov.w r2, @r3
    mov.w .L_wpool_060290BA, r10
    add #0xA, r3
    mov.l .L_pool_060290E8, r4
    mov.l .L_pool_060290D8, r2
    mov.w r10, @r2
    mov.w r13, @r1
    mov.w r5, @r3
    add #0xA, r3
    mov.l .L_pool_060290F0, r1
    mov.l .L_pool_060290E0, r2
    mov.w r2, @r0
    add #0x6, r0
    mov.l .L_pool_060290EC, r2
    mov.w r4, @r2
    mov.w r4, @r3
    mov.w r1, @r0
    mov.w .L_wpool_060290BC, r2
    mov.l .L_pool_060290F4, r1
    mov.w .L_wpool_060290BE, r3
    mov.w r2, @r1
    mov.l .L_pool_060290F8, r2
    mov.w r3, @r2
    mov.w .L_wpool_060290C0, r0
    mov.l .L_pool_060290FC, r3
    mov.w r0, @r3
    mov #0x0, r14
    mov.l .L_pool_06029104, r2
    mov.w .L_wpool_060290C2, r1
    mov.l .L_pool_06029100, r0
    mov.w r1, @r0
    mov.w r14, @r2
    mov #0xF, r1
    mov.l .L_pool_0602910C, r0
    add #0x28, r2
    mov.l .L_pool_06029108, r3
    mov.w r14, @r3
    mov.w r1, @r0
    add #0xE, r3
    mov.w r14, @r2
    mov.w r14, @r3
    mov.l .L_pool_06029110, r1
    mov #0x55, r3
    mov.l .L_pool_06029118, r0
    mov.w r14, @r1
    mov.l .L_pool_06029114, r2
    mov.w r14, @r2
    mov.w r3, @r0
    mov #0x22, r3
    mov.l .L_pool_06029120, r2
    add #0xA, r0
    mov.l .L_pool_0602911C, r1
    mov.w r14, @r1
    mov.w r3, @r2
    add #0xC, r1
    mov.w r13, @r0
    mov #0x12, r3
    mov.w r3, @r1
    add #0xC, r2
    mov.w .L_wpool_060290C4, r7
    mov.w r5, @r2
    mov.w .L_wpool_060290C6, r6
    mov.w .L_wpool_060290C8, r5
    mov.l .L_set_window_06029124, r3
    jsr @r3
    mov r14, r4
    mov.l .L_laps_scroll_06029128, r4
    mov.l .L_pool_0602912C, r2
    mov.l r14, @r4
    mov.l r2, @(4, r4)
    mov.l .L_pool_06029130, r3
    mov.l .L_pool_06029134, r5
    mov.w r10, @r3
    mov.l r2p_setup_at, r2
    jsr @r2
    mov r14, r4
    mov.l .L_copy_to_vram_0602913C, r11
    mov.l .L_DAT_0603AC48_06029140, r3
    mov.l @r3, r6
    mov.l .L_DAT_06039048_06029144, r4
    jsr @r11
    mov r14, r5
    mov r13, r6
    mov.l .L_DAT_0603AC28_0602914C, r4
    mov.w .L_wpool_060290CA, r8
    mov.l .L_load_colours_06029148, r12
    jsr @r12
    mov r8, r5
    mov.l .L_DAT_0603EC2C_06029150, r2
    mov.l .L_pool_06029154, r5
    mov.l .L_DAT_0603ACAC_06029158, r4
    jsr @r11
    mov.l @r2, r6
    mov.w .L_wpool_060290CC, r5
    mov.l .L_DAT_0603EC0C_0602915C, r4
    jsr @r12
    mov r13, r6
    mov.l .L_DAT_06049CB0_06029160, r3
    mov.l .L_pool_06029164, r5
    mov.l .L_DAT_0603EC30_06029168, r4
    jsr @r11
    mov.l @r3, r6
    mov.w .L_wpool_060290CE, r5
    mov.l .L_DAT_06049CB4_0602916C, r4
    jsr @r12
    mov r8, r6
    mov.l r2p_table_at, r9
    mov.l r2p_cars_at, r6
    mov.b @r6, r6
    shll2 r6
    shll2 r6
    add r9, r6
    bra .L_06029178
    nop
.L_wpool_060290B6:
    .2byte 0x00C3
.L_wpool_060290B8:
    .2byte 0x080F
.L_wpool_060290BA:
    .2byte 0x0300
.L_wpool_060290BC:
    .2byte 0x5644
.L_wpool_060290BE:
    .2byte 0x12EE
.L_wpool_060290C0:
    .2byte 0x30EE
.L_wpool_060290C2:
    .2byte 0x77EE
.L_wpool_060290C4:
    .2byte 0x0148
.L_wpool_060290C6:
    .2byte 0x02BF
.L_wpool_060290C8:
    .2byte 0x0088
.L_wpool_060290CA:
    .2byte 0x0100
.L_wpool_060290CC:
    .2byte 0x0140
.L_wpool_060290CE:
    .2byte 0x0200
    .balign 4
.L_pool_060290D0:
    .4byte VDP2_TVMD
.L_pool_060290D4:
    .4byte VDP2_BGON
.L_pool_060290D8:
    .4byte VDP2_RAMCTL
.L_pool_060290DC:
    .4byte VDP2_CHCTLA
.L_pool_060290E0:
    .4byte 0x0000C000
.L_pool_060290E4:
    .4byte VDP2_PNCN0
.L_pool_060290E8:
    .4byte 0x0000C020
.L_pool_060290EC:
    .4byte VDP2_PNCN1
.L_pool_060290F0:
    .4byte 0x0000C00C
.L_pool_060290F4:
    .4byte VDP2_CYCA0L
.L_pool_060290F8:
    .4byte VDP2_CYCA1L
.L_pool_060290FC:
    .4byte VDP2_CYCB0L
.L_pool_06029100:
    .4byte VDP2_CYCB1L
.L_pool_06029104:
    .4byte VDP2_CCCTL
.L_pool_06029108:
    .4byte VDP2_CCRNA
.L_pool_0602910C:
    .4byte VDP2_CLOFEN
.L_pool_06029110:
    .4byte VDP2_COAB
.L_pool_06029114:
    .4byte BACK_COLOUR
.L_pool_06029118:
    .4byte VDP2_PLSZ
.L_pool_0602911C:
    .4byte VDP2_MPOFN
.L_pool_06029120:
    .4byte VDP2_MPABN0
.L_set_window_06029124:
    .4byte set_window
.L_laps_scroll_06029128:
    .4byte laps_scroll
.L_pool_0602912C:
    .4byte 0xFF780000
.L_pool_06029130:
    .4byte VDP2_WCTLA
.L_pool_06029134:
    .4byte 0x0000FEA8
    /* == Ultimate: result2p_pictures == */
    /* Where tools/name_pictures.py's code is, past the program's end. */
    .global r2p_setup_at
r2p_setup_at:
    .4byte OUR_PICTURES_CODE  /* r2p_setup, was 06029DE4 (NBG0's scroll) */
.L_copy_to_vram_0602913C:
    .4byte copy_to_vram
.L_DAT_0603AC48_06029140:
    .4byte DAT_0603AC48
.L_DAT_06039048_06029144:
    .4byte DAT_06039048
.L_load_colours_06029148:
    .4byte load_colours
.L_DAT_0603AC28_0602914C:
    .4byte DAT_0603AC28
.L_DAT_0603EC2C_06029150:
    .4byte DAT_0603EC2C
.L_pool_06029154:
    .4byte 0x000141E0
.L_DAT_0603ACAC_06029158:
    .4byte DAT_0603ACAC
.L_DAT_0603EC0C_0602915C:
    .4byte DAT_0603EC0C
.L_DAT_06049CB0_06029160:
    .4byte DAT_06049CB0
.L_pool_06029164:
    .4byte 0x00060000
.L_DAT_0603EC30_06029168:
    .4byte DAT_0603EC30
.L_DAT_06049CB4_0602916C:
    .4byte DAT_06049CB4
    /* == Ultimate: result2p_pictures == */
    /* Its table of the cars' pictures. */
    .global r2p_table_at
r2p_table_at:
    .4byte OUR_CAR_PICTURES  /* table, was 0608C344 */
    /* == Ultimate: result2p_pictures == */
    /* Its two cars. */
    .global r2p_cars_at
r2p_cars_at:
    .4byte OUR_CAR_1  /* cars, was 002FC230 (player 1's car) */
.L_06029178:
    mov.l r6, @r15
    mov.l @(12, r6), r6
    mov.w .L_wpool_060292B6, r5
    mov.l @r15, r4
    jsr @r11
    mov.l @r4, r4
    mov.l r2p_car_2_at, r6
    mov.b @r6, r6
    mov.l .L_pool_060292D0, r5
    shll2 r6
    shll2 r6
    add r9, r6
    mov.l r6, @r15
    mov.l @(12, r6), r6
    mov.l @r15, r4
    jsr @r11
    mov.l @r4, r4
    mov r8, r6
    mov.l .L_DAT_0608C3F4_060292D4, r4
    jsr @r12
    mov r10, r5
    mov.l .L_DAT_06039044_060292D8, r3
    mov.l .L_pool_060292DC, r5
    mov.l .L_DAT_06038484_060292E0, r4
    jsr @r11
    mov.l @r3, r6
    mov.l .L_pool_060292E4, r8
    mov.l .L_DAT_06038480_060292E8, r2
    mov.l .L_DAT_060362A0_060292EC, r4
    mov.l @r2, r6
    jsr @r11
    mov r8, r5
    mov.l .L_DAT_0604CD54_060292F0, r3
    mov.w .L_wpool_060292B8, r5
    mov.l .L_DAT_06049EB4_060292F4, r4
    jsr @r11
    mov.l @r3, r6
    mov.w .L_wpool_060292BA, r5
    mov.l .L_DAT_06038460_060292F8, r4
    jsr @r12
    mov r13, r6
    mov.w .L_wpool_060292BC, r5
    mov.l .L_DAT_06038440_060292FC, r4
    jsr @r12
    mov r13, r6
    mov.w .L_wpool_060292BE, r5
    mov.l .L_DAT_06039024_06029300, r4
    jsr @r12
    mov r13, r6
    mov.w .L_wpool_060292C0, r5
    mov.l .L_DAT_0604CD34_06029304, r4
    jsr @r12
    mov r13, r6
    mov.w .L_wpool_060292C2, r5
    mov.l .L_DAT_0603AC4C_06029308, r4
    jsr @r12
    mov #0x30, r6
    mov.w .L_wpool_060292C4, r2
    mov.l .L_pool_0602930C, r3
    mov.l r2, @-r15
    mov.l r3, @-r15
    mov #0x58, r2
    mov.l .L_pool_06029310, r1
    mov.b @r1, r13
    mov.l .L_course_names_06029314, r3
    mov r14, r1
    shll2 r13
    shll r13
    add r3, r13
    mov #0x9, r3
    mov.w @(6, r13), r0
    extu.w r0, r0
    mov.l r0, @-r15
    mov.w @(4, r13), r0
    mov.w r0, @(16, r15)
    extu.w r0, r0
    mov.l r0, @(12, r15)
    mov.l r0, @-r15
    mov.l r3, @-r15
    mov.w @(24, r15), r0
    extu.w r0, r0
    sub r0, r2
    mov.l .L_pool_06029318, r0
    cmp/gt r2, r1
    addc r1, r2
    shar r2
    mov.l r2, @-r15
    mov.l r0, @-r15
    mov.l @(28, r15), r7
    mov r1, r6
    mov.l .L_put_box_0602931C, r2
    mov r1, r5
    jsr @r2
    mov.l @r13, r4
    mov.w .L_wpool_060292C6, r3
    mov #0x38, r1
    mov.l .L_pool_06029324, r5
    mov r14, r7
    mov.l .L_DAT_06033C20_06029328, r4
    mov.l r3, @-r15
    mov.l .L_pool_06029320, r2
    mov #0x58, r3
    mov.l r2, @-r15
    mov.l r1, @-r15
    mov.l r3, @-r15
    mov.l .L_put_box_256_0602932C, r2
    jsr @r2
    mov r14, r6
    add #0x2C, r15
    mov r14, r13
    mov #0x2, r14
.L_06029256:
    mov #0x0, r5
    bsr draw_player_mark
    mov r13, r4
    add #0x1, r13
    mov #0x0, r5
    bsr draw_player_mark
    mov r13, r4
    add #0x1, r13
    cmp/ge r14, r13
    bf .L_06029256
    mov #0xA, r12
    mov.l r2p_cars_again_at, r13
    mov.w .L_wpool_060292B6, r14
.L_06029270:
    mov.l r10, @-r15
    mov #0x0, r7
    mov.l .L_pool_06029334, r5
    mov r12, r6
    mov.l .L_put_box_256_0602932C, r3
    mov.l r14, @-r15
    mov.b @r13, r11
    shll2 r11
    shll2 r11
    add r9, r11
    mov.w @(10, r11), r0
    extu.w r0, r0
    mov.l r0, @-r15
    mov.w @(8, r11), r0
    extu.w r0, r0
    mov.l r0, @-r15
    jsr @r3
    mov.l @(4, r11), r4
    mov.w .L_wpool_060292C8, r2
    add #0x10, r15
    add #0x24, r12
    add r2, r14
    cmp/ge r8, r14
    bf/s .L_06029270
    add #0x1, r13
    add #0x8, r15
    lds.l @r15+, pr
    mov.l @r15+, r8
    mov.l @r15+, r9
    mov.l @r15+, r10
    mov.l @r15+, r11
    mov.l @r15+, r12
    mov.l @r15+, r13
    rts
    mov.l @r15+, r14
.L_wpool_060292B6:
    .2byte 0x4C80
.L_wpool_060292B8:
    .2byte 0x1E00
.L_wpool_060292BA:
    .2byte 0x0110
.L_wpool_060292BC:
    .2byte 0x0120
.L_wpool_060292BE:
    .2byte 0x0130
.L_wpool_060292C0:
    .2byte 0x0190
.L_wpool_060292C2:
    .2byte 0x01A0
.L_wpool_060292C4:
    .2byte 0x0140
.L_wpool_060292C6:
    .2byte 0x0200
.L_wpool_060292C8:
    .2byte 0x6400
    .2byte 0xFFFF
    .balign 4
    /* == Ultimate: result2p_pictures == */
    /* The second of them. */
    .global r2p_car_2_at
r2p_car_2_at:
    .4byte OUR_CAR_2  /* cars + 1, was 002FC231 (player 2's car) */
.L_pool_060292D0:
    .4byte 0x0000B080
.L_DAT_0608C3F4_060292D4:
    .4byte DAT_0608C3F4
.L_DAT_06039044_060292D8:
    .4byte DAT_06039044
.L_pool_060292DC:
    .4byte 0x00013640
.L_DAT_06038484_060292E0:
    .4byte DAT_06038484
.L_pool_060292E4:
    .4byte 0x00011480
.L_DAT_06038480_060292E8:
    .4byte DAT_06038480
.L_DAT_060362A0_060292EC:
    .4byte DAT_060362A0
.L_DAT_0604CD54_060292F0:
    .4byte DAT_0604CD54
.L_DAT_06049EB4_060292F4:
    .4byte DAT_06049EB4
.L_DAT_06038460_060292F8:
    .4byte DAT_06038460
.L_DAT_06038440_060292FC:
    .4byte DAT_06038440
.L_DAT_06039024_06029300:
    .4byte DAT_06039024
.L_DAT_0604CD34_06029304:
    .4byte DAT_0604CD34
.L_DAT_0603AC4C_06029308:
    .4byte DAT_0603AC4C
.L_pool_0602930C:
    .4byte 0x000141E0
.L_pool_06029310:
    .4byte SHARED_COURSE
.L_course_names_06029314:
    .4byte course_names
.L_pool_06029318:
    .4byte PAGES_NBG2
.L_put_box_0602931C:
    .4byte put_box
.L_pool_06029320:
    .4byte 0x00060000
.L_pool_06029324:
    .4byte PAGES_NBG3
.L_DAT_06033C20_06029328:
    .4byte DAT_06033C20
.L_put_box_256_0602932C:
    .4byte put_box_256
    /* == Ultimate: result2p_pictures == */
    /* The two cars again, for the maps. */
    .global r2p_cars_again_at
r2p_cars_again_at:
    .4byte OUR_CAR_1  /* cars, was 002FC230 (both cars, for the maps) */
.L_pool_06029334:
    .4byte PAGES_NBG0
