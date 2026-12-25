/* draw_car_picture: CCE's 0602F83E-0602FAE5
 * Draws player r4's car at column r5, row r6; copies its picture to VRAM first. */
    .global draw_car_picture
draw_car_picture:
    mov r4, r0
    mov.l r14, @-r15
    mov.l r13, @-r15
    mov.l r12, @-r15
    mov.l r11, @-r15
    mov.l r10, @-r15
    mov.l r9, @-r15
    mov.l r8, @-r15
    sts.l pr, @-r15
    add #-0xC, r15
    mov.b r0, @(8, r15)
    mov r5, r0
    mov.w r0, @(4, r15)
    mov.w r6, @r15
    mov.b @(8, r15), r0
    tst r0, r0
    bf .L_0602F894
    mov.l .L_pool_0602F890, r14
    bra .L_0602F896
    nop
.L_wpool_0602F866:
    .2byte 0x00B0
    .balign 4
.L_pool_0602F868:
    .4byte CHARS_TEXT
.L_pool_0602F86C:
    .4byte MAP_NBG2
.L_pool_0602F870:
    .4byte SELECT_CAR_SELECT_MAP
.L_draw_picture_0602F874:
    .4byte draw_picture
.L_menu_state_0602F878:
    .4byte menu_state
.L_draw_course_times_0602F87C:
    .4byte draw_course_times
.L_pool_0602F880:
    .4byte SHARED_MIRRORED
.L_draw_mirror_mark_0602F884:
    .4byte draw_mirror_mark
.L_pool_0602F888:
    .4byte SHARED_MODE
.L_pool_0602F88C:
    .4byte SHARED_MENU_PLAYER
.L_pool_0602F890:
    .4byte CHARS_CAR_1
.L_0602F894:
    mov.l .L_pool_0602F8EC, r14
.L_0602F896:
    mov.l .L_pool_0602F8F0, r11
    mov.w .L_wpool_0602F8E8, r12
    mov.l r12, @-r15
    mov.l r14, @-r15
    mov.l r11, @-r15
    mov.b @(13, r15), r0
    mov r0, r7
    mov.w @(16, r15), r0
    add #0x1E, r7
    mov.w .L_wpool_0602F8EA, r3
    mov r0, r6
    mov.l .L_clear_box_256_0602F8F4, r2
    add #0xD, r6
    mov.b @(13, r15), r0
    mov r0, r5
    mov.w @(16, r15), r0
    mov r0, r4
    jsr @r2
    add r3, r5
    mov.l .L_copy_bytes_0602F8F8, r8
    mov #0x1B, r9
    mov.l .L_pool_0602F8FC, r1
    add #0xC, r15
    mov.w @r15, r10
    extu.w r10, r10
    mov.w @(4, r15), r0
    mov r0, r13
    mov.b @(8, r15), r0
    extu.w r13, r13
    mov.b @(r0, r1), r0
    mov #0xB, r1
    cmp/hs r1, r0
    bf .L_0602F8DC
    bra .L_0602FAD2
    nop
.L_0602F8DC:
    shll r0
    mov r0, r1
    mova DAT_0602F900, r0
    mov.w @(r0, r1), r0
    braf r0
    nop
.L_base_0602F8E8:
.L_wpool_0602F8E8:
    .2byte 0x0300
.L_wpool_0602F8EA:
    .2byte 0x00FE
    .balign 4
.L_pool_0602F8EC:
    .4byte CHARS_CAR_2
.L_pool_0602F8F0:
    .4byte MAP_NBG3
.L_clear_box_256_0602F8F4:
    .4byte clear_box_256
.L_copy_bytes_0602F8F8:
    .4byte copy_bytes
.L_pool_0602F8FC:
    .4byte SHARED_CAR_1
    .balign 4
    /* == Ultimate: car_pictures == */
    /* Every car's picture case (0-7 and the horses 9-10, as 8 already) goes */
    /* to the code, which draws a car on DUSA's body or puts CCE's colours back */
    /* and goes on to the car's own case. The horses went straight to their own */
    /* cases before, so with one player they kept the colours of the picture */
    /* drawn before them (a '95 car's or the Gallop's): Uma's picture came out */
    /* in another car's palette (Reddit, 2026-11-09). */
DAT_0602F900:
    .2byte car_picture_all - .L_base_0602F8E8  /* the Hornet, was 0x006A */
    .2byte car_picture_all - .L_base_0602F8E8  /* the Gallop, was 0x004C */
    .2byte car_picture_all - .L_base_0602F8E8  /* Max, was 0x00C4 */
    .2byte car_picture_all - .L_base_0602F8E8  /* Phoenix, was 0x0100 */
    .2byte car_picture_all - .L_base_0602F8E8  /* Oriole, was 0x00E2 */
    .2byte car_picture_all - .L_base_0602F8E8  /* Magic, was 0x00A6 */
    .2byte car_picture_all - .L_base_0602F8E8  /* Wolf, was 0x0088 */
    .2byte car_picture_all - .L_base_0602F8E8  /* Balance, was 0x002E */
    .2byte car_picture_all - .L_base_0602F8E8  /* the Daytona, as it was */
    .2byte car_picture_all - .L_base_0602F8E8  /* horse 1, was 0x01A8 */
    .2byte car_picture_all - .L_base_0602F8E8  /* horse 2, was 0x01C6 */
    /* draw_car_picture's case for car 7 (002FC230 + player). tools/car_pictures.py's code comes here
     * for a car that isn't on DUSA's body. */
    .global car_picture_7
car_picture_7:
    mov.l .L_pool_0602FA24, r3
    mov.l .L_pool_0602FA28, r4
    mov.l @r3, r6
    jsr @r8
    mov r14, r5
    mov.l r12, @-r15
    mov #0xD, r2
    mov.l .L_pool_0602FA2C, r4
    mov r10, r7
    mov.l r14, @-r15
    mov r13, r6
    mov.l r9, @-r15
    mov.l r2, @-r15
    bra car_picture_put
    mov r11, r5
    /* draw_car_picture's case for car 1 (002FC230 + player). tools/car_pictures.py's code comes here
     * for a car that isn't on DUSA's body. */
    .global car_picture_1
car_picture_1:
    mov.l .L_pool_0602FA30, r3
    mov.l @r3, r6
    mov.l .L_pool_0602FA34, r4
    jsr @r8
    mov r14, r5
    mov #0xD, r2
    mov.l .L_pool_0602FA38, r4
    mov r10, r7
    mov.l r12, @-r15
    mov r13, r6
    mov.l r14, @-r15
    mov.l r9, @-r15
    mov.l r2, @-r15
    bra car_picture_put
    mov r11, r5
    /* draw_car_picture's case for car 0 (002FC230 + player). tools/car_pictures.py's code comes here
     * for a car that isn't on DUSA's body. */
    .global car_picture_0
car_picture_0:
    mov.l .L_pool_0602FA3C, r3
    mov.l .L_pool_0602FA40, r4
    mov.l @r3, r6
    jsr @r8
    mov r14, r5
    mov.l r12, @-r15
    mov #0xD, r2
    mov.l .L_pool_0602FA44, r4
    mov r10, r7
    mov.l r14, @-r15
    mov r13, r6
    mov.l r9, @-r15
    mov.l r2, @-r15
    bra car_picture_put
    mov r11, r5
    /* draw_car_picture's case for car 6 (002FC230 + player). tools/car_pictures.py's code comes here
     * for a car that isn't on DUSA's body. */
    .global car_picture_6
car_picture_6:
    mov.l .L_pool_0602FA48, r3
    mov.l @r3, r6
    mov.l .L_pool_0602FA4C, r4
    jsr @r8
    mov r14, r5
    mov #0xD, r2
    mov.l .L_pool_0602FA50, r4
    mov r10, r7
    mov.l r12, @-r15
    mov r13, r6
    mov.l r14, @-r15
    mov.l r9, @-r15
    mov.l r2, @-r15
    bra car_picture_put
    mov r11, r5
    /* draw_car_picture's case for car 5 (002FC230 + player). tools/car_pictures.py's code comes here
     * for a car that isn't on DUSA's body. */
    .global car_picture_5
car_picture_5:
    mov.l .L_pool_0602FA54, r3
    mov.l .L_pool_0602FA58, r4
    mov.l @r3, r6
    jsr @r8
    mov r14, r5
    mov.l r12, @-r15
    mov #0xD, r2
    mov.l .L_pool_0602FA5C, r4
    mov r10, r7
    mov.l r14, @-r15
    mov r13, r6
    mov.l r9, @-r15
    mov.l r2, @-r15
    bra car_picture_put
    mov r11, r5
    /* draw_car_picture's case for car 2 (002FC230 + player). tools/car_pictures.py's code comes here
     * for a car that isn't on DUSA's body. */
    .global car_picture_2
car_picture_2:
    mov.l .L_pool_0602FA60, r3
    mov.l @r3, r6
    mov.l .L_pool_0602FA64, r4
    jsr @r8
    mov r14, r5
    mov #0xD, r2
    mov.l .L_pool_0602FA68, r4
    mov r10, r7
    mov.l r12, @-r15
    mov r13, r6
    mov.l r14, @-r15
    mov.l r9, @-r15
    mov.l r2, @-r15
    bra car_picture_put
    mov r11, r5
    /* draw_car_picture's case for car 4 (002FC230 + player). tools/car_pictures.py's code comes here
     * for a car that isn't on DUSA's body. */
    .global car_picture_4
car_picture_4:
    mov.l .L_pool_0602FA6C, r3
    mov.l .L_pool_0602FA70, r4
    mov.l @r3, r6
    jsr @r8
    mov r14, r5
    mov.l r12, @-r15
    mov #0xD, r2
    mov.l .L_pool_0602FA74, r4
    mov r10, r7
    mov.l r14, @-r15
    mov r13, r6
    mov.l r9, @-r15
    mov.l r2, @-r15
    bra car_picture_put
    mov r11, r5
    /* draw_car_picture's case for car 3 (002FC230 + player). tools/car_pictures.py's code comes here
     * for a car that isn't on DUSA's body. */
    .global car_picture_3
car_picture_3:
    mov.l .L_pool_0602FA78, r3
    mov.l @r3, r6
    mov.l .L_pool_0602FA7C, r4
    jsr @r8
    mov r14, r5
    mov #0xD, r2
    mov.l .L_pool_0602FA80, r4
    mov r10, r7
    mov.l r12, @-r15
    mov r13, r6
    mov.l r14, @-r15
    mov.l r9, @-r15
    mov.l r2, @-r15
    bra car_picture_put
    mov r11, r5
    /* == Ultimate: car_pictures == */
    /* Where draw_car_picture sends every car: tools/car_pictures.py's code draws a car on DUSA's
     * body and sends any other to its own case, car_picture_0 to car_picture_10. */
    .global car_picture_all
car_picture_all:
    mov.l .L_pool_0602FA0C, r0  /* was case 8's draw of Sega's picture */
    jmp @r0
    nop
    .balign 4
.L_pool_0602FA0C:
    .4byte SELECT_OUR_CODE
    .balign 4
.L_pool_0602FA24:
    .4byte SELECT_BALANCE_SIZE
.L_pool_0602FA28:
    .4byte SELECT_BALANCE_CHARS
.L_pool_0602FA2C:
    .4byte SELECT_BALANCE_MAP
.L_pool_0602FA30:
    .4byte SELECT_GALLOP_SIZE
.L_pool_0602FA34:
    .4byte SELECT_GALLOP_CHARS
.L_pool_0602FA38:
    .4byte SELECT_GALLOP_MAP
.L_pool_0602FA3C:
    .4byte SELECT_HORNET_SIZE
.L_pool_0602FA40:
    .4byte SELECT_HORNET_CHARS
.L_pool_0602FA44:
    .4byte SELECT_HORNET_MAP
.L_pool_0602FA48:
    .4byte SELECT_WOLF_SIZE
.L_pool_0602FA4C:
    .4byte SELECT_WOLF_CHARS
.L_pool_0602FA50:
    .4byte SELECT_WOLF_MAP
.L_pool_0602FA54:
    .4byte SELECT_MAGIC_SIZE
.L_pool_0602FA58:
    .4byte SELECT_MAGIC_CHARS
.L_pool_0602FA5C:
    .4byte SELECT_MAGIC_MAP
.L_pool_0602FA60:
    .4byte SELECT_MAX_SIZE
.L_pool_0602FA64:
    .4byte SELECT_MAX_CHARS
.L_pool_0602FA68:
    .4byte SELECT_MAX_MAP
.L_pool_0602FA6C:
    .4byte SELECT_ORIOLE_SIZE
.L_pool_0602FA70:
    .4byte SELECT_ORIOLE_CHARS
.L_pool_0602FA74:
    .4byte SELECT_ORIOLE_MAP
.L_pool_0602FA78:
    .4byte SELECT_PHOENIX_SIZE
.L_pool_0602FA7C:
    .4byte SELECT_PHOENIX_CHARS
.L_pool_0602FA80:
    .4byte SELECT_PHOENIX_MAP
    /* == Ultimate: car_pictures == */
DAT_0602FA84:
    .ascii "PICS95.B"  /* "PICS95.BIN" */
    .balign 4
.L_pool_0602FA8C:
    .4byte 0x494E0000
    /* draw_car_picture's case for car 9 (002FC230 + player). tools/car_pictures.py's code comes here
     * for a car that isn't on DUSA's body. */
    .global car_picture_9
car_picture_9:
    mov.l .L_pool_0602FD18, r3
    mov.l @r3, r6
    mov.l .L_pool_0602FD1C, r4
    jsr @r8
    mov r14, r5
    mov #0xD, r2
    mov.l .L_pool_0602FD20, r4
    mov r10, r7
    mov.l r12, @-r15
    mov r13, r6
    mov.l r14, @-r15
    mov.l r9, @-r15
    mov.l r2, @-r15
    bra car_picture_put
    mov r11, r5
    /* draw_car_picture's case for car 10 (002FC230 + player). tools/car_pictures.py's code comes
     * here for a car that isn't on DUSA's body. */
    .global car_picture_10
car_picture_10:
    mov.l .L_pool_0602FD24, r3
    mov.l .L_pool_0602FD28, r4
    mov.l @r3, r6
    jsr @r8
    mov r14, r5
    mov.l r12, @-r15
    mov #0xD, r2
    mov.l .L_pool_0602FD2C, r4
    mov r10, r7
    mov.l r14, @-r15
    mov r13, r6
    mov.l r9, @-r15
    mov r11, r5
    mov.l r2, @-r15
    /* The end of the car's picture: put_box, and the frame given back. tools/car_pictures.py's code
     * comes back here. */
    .global car_picture_put
car_picture_put:
    mov.l .L_put_box_256_0602FD30, r3
    jsr @r3
    nop
    add #0x10, r15
.L_0602FAD2:
    add #0xC, r15
    lds.l @r15+, pr
    mov.l @r15+, r8
    mov.l @r15+, r9
    mov.l @r15+, r10
    mov.l @r15+, r11
    mov.l @r15+, r12
    mov.l @r15+, r13
    rts
    mov.l @r15+, r14
