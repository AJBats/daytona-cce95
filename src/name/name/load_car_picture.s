/* load_car_picture: CCE's 06029BE8-06029E13
 * Loads the picture of the player's car, one of 11, to NBG1 (our name_pictures puts its own in for
 * a car on DUSA's body). */

/* Ultimate, name_pictures:
 * The name entry's picture of a car raced on DUSA's body is ours, in the livery of the gearbox it
 * raced with (docs/car_select.md, "The name entry's pictures").
 *
 * The name entry (NAME.BIN) draws the player's car at its state 0
 * (06029BE8): a switch on the car (002FC230, from 0) over eleven cases,
 * each copying its picture's chars to VRAM 0x40000, then its 32 x 12 map
 * (0602D22E), from NAMED.BIN at 0x220000; car 11 and up draws none. The
 * switch's load of the car now calls the code in NAMED.BIN's tail
 * (tools/name_pictures.py), whose literal was the car byte's only use: it
 * draws a car on DUSA's body from that car's picture file and returns 11,
 * or returns the car for its own case, as CCE had it.
 */

    .global load_car_picture
load_car_picture:
    mov.l r14, @-r15
    mov.l r13, @-r15
    mov.l r12, @-r15
    mov.l r11, @-r15
    mov.l r10, @-r15
    mov.l r9, @-r15
    sts.l pr, @-r15
    mov #0xC, r9
    mov.l .L_put_box_256_06029C20, r10
    mov.l .L_copy_bytes_06029C24, r11
    mov.w .L_wpool_06029C1C, r12
    mov.l .L_pool_06029C28, r13
    mov.l .L_pool_06029C2C, r14
    mov.l name_picture_at, r0
    /* == Ultimate: name_pictures == */
    jsr @r0  /* was mov.b @r0,r0 */
    nop  /* was mov #11,r1 (the code sets r1 to 11) */
    cmp/hs r1, r0
    bf .L_06029C10
    bra .L_06029E04
    nop
.L_06029C10:
    shll r0
    mov r0, r1
    mova DAT_06029C34, r0
    mov.w @(r0, r1), r0
    braf r0
    nop
.L_base_06029C1C:
.L_wpool_06029C1C:
    .2byte 0x0300
    .2byte 0xFFFF
    .balign 4
.L_put_box_256_06029C20:
    .4byte put_box_256
.L_copy_bytes_06029C24:
    .4byte copy_bytes
.L_pool_06029C28:
    .4byte MAP_NBG1
.L_pool_06029C2C:
    .4byte CHARS_PICTURE
    /* == Ultimate: name_pictures == */
    /* Where tools/name_pictures.py's code is, in NAMED.BIN's tail. */
    .global name_picture_at
name_picture_at:
    .4byte NAMED_OUR_CODE  /* name_picture, was 002FC230 (the car) */
    .balign 4
DAT_06029C34:
    .2byte .L_06029C86 - .L_base_06029C1C
    .2byte .L_06029C68 - .L_base_06029C1C
    .2byte .L_06029CE0 - .L_base_06029C1C
    .2byte .L_06029D1C - .L_base_06029C1C
    .2byte .L_06029CFE - .L_base_06029C1C
    .2byte .L_06029CC2 - .L_base_06029C1C
    .2byte .L_06029CA4 - .L_base_06029C1C
    .2byte .L_06029C4A - .L_base_06029C1C
    .2byte .L_06029D3A - .L_base_06029C1C
    .2byte .L_06029DC4 - .L_base_06029C1C
    .2byte .L_06029DE2 - .L_base_06029C1C
.L_06029C4A:
    mov.l .L_pool_06029D58, r3
    mov.l .L_pool_06029D5C, r4
    mov.l @r3, r6
    jsr @r11
    mov r14, r5
    mov.l r12, @-r15
    mov #0x20, r2
    mov.l .L_pool_06029D60, r4
    mov #0x2A, r7
    mov.l r14, @-r15
    mov #0x14, r6
    mov.l r9, @-r15
    mov.l r2, @-r15
    bra .L_06029DFE
    mov r13, r5
.L_06029C68:
    mov.l .L_pool_06029D64, r2
    mov.l @r2, r6
    mov.l .L_pool_06029D68, r4
    jsr @r11
    mov r14, r5
    mov #0x20, r3
    mov.l .L_pool_06029D6C, r4
    mov #0x2A, r7
    mov.l r12, @-r15
    mov #0x14, r6
    mov.l r14, @-r15
    mov.l r9, @-r15
    mov.l r3, @-r15
    bra .L_06029DFE
    mov r13, r5
.L_06029C86:
    mov.l .L_pool_06029D70, r3
    mov.l .L_pool_06029D74, r4
    mov.l @r3, r6
    jsr @r11
    mov r14, r5
    mov.l r12, @-r15
    mov #0x20, r2
    mov.l .L_pool_06029D78, r4
    mov #0x2A, r7
    mov.l r14, @-r15
    mov #0x14, r6
    mov.l r9, @-r15
    mov.l r2, @-r15
    bra .L_06029DFE
    mov r13, r5
.L_06029CA4:
    mov.l .L_pool_06029D7C, r2
    mov.l @r2, r6
    mov.l .L_pool_06029D80, r4
    jsr @r11
    mov r14, r5
    mov #0x20, r3
    mov.l .L_pool_06029D84, r4
    mov #0x2A, r7
    mov.l r12, @-r15
    mov #0x14, r6
    mov.l r14, @-r15
    mov.l r9, @-r15
    mov.l r3, @-r15
    bra .L_06029DFE
    mov r13, r5
.L_06029CC2:
    mov.l .L_pool_06029D88, r3
    mov.l .L_pool_06029D8C, r4
    mov.l @r3, r6
    jsr @r11
    mov r14, r5
    mov.l r12, @-r15
    mov #0x20, r2
    mov.l .L_pool_06029D90, r4
    mov #0x2A, r7
    mov.l r14, @-r15
    mov #0x14, r6
    mov.l r9, @-r15
    mov.l r2, @-r15
    bra .L_06029DFE
    mov r13, r5
.L_06029CE0:
    mov.l .L_pool_06029D94, r2
    mov.l @r2, r6
    mov.l .L_pool_06029D98, r4
    jsr @r11
    mov r14, r5
    mov #0x20, r3
    mov.l .L_pool_06029D9C, r4
    mov #0x2A, r7
    mov.l r12, @-r15
    mov #0x14, r6
    mov.l r14, @-r15
    mov.l r9, @-r15
    mov.l r3, @-r15
    bra .L_06029DFE
    mov r13, r5
.L_06029CFE:
    mov.l .L_pool_06029DA0, r3
    mov.l .L_pool_06029DA4, r4
    mov.l @r3, r6
    jsr @r11
    mov r14, r5
    mov.l r12, @-r15
    mov #0x20, r2
    mov.l .L_pool_06029DA8, r4
    mov #0x2A, r7
    mov.l r14, @-r15
    mov #0x14, r6
    mov.l r9, @-r15
    mov.l r2, @-r15
    bra .L_06029DFE
    mov r13, r5
.L_06029D1C:
    mov.l .L_pool_06029DAC, r2
    mov.l @r2, r6
    mov.l .L_pool_06029DB0, r4
    jsr @r11
    mov r14, r5
    mov #0x20, r3
    mov.l .L_pool_06029DB4, r4
    mov #0x2A, r7
    mov.l r12, @-r15
    mov #0x14, r6
    mov.l r14, @-r15
    mov.l r9, @-r15
    mov.l r3, @-r15
    bra .L_06029DFE
    mov r13, r5
.L_06029D3A:
    mov.l .L_pool_06029DB8, r3
    mov.l .L_pool_06029DBC, r4
    mov.l @r3, r6
    jsr @r11
    mov r14, r5
    mov.l r12, @-r15
    mov #0x20, r2
    mov.l .L_pool_06029DC0, r4
    mov #0x2A, r7
    mov.l r14, @-r15
    mov #0x14, r6
    mov.l r9, @-r15
    mov.l r2, @-r15
    bra .L_06029DFE
    mov r13, r5
    .balign 4
.L_pool_06029D58:
    .4byte NAMED_BALANCE_SIZE
.L_pool_06029D5C:
    .4byte NAMED_BALANCE_CHARS
.L_pool_06029D60:
    .4byte NAMED_BALANCE_MAP
.L_pool_06029D64:
    .4byte NAMED_GALLOP_SIZE
.L_pool_06029D68:
    .4byte NAMED_GALLOP_CHARS
.L_pool_06029D6C:
    .4byte NAMED_GALLOP_MAP
.L_pool_06029D70:
    .4byte NAMED_HORNET_SIZE
.L_pool_06029D74:
    .4byte NAMED_HORNET_CHARS
.L_pool_06029D78:
    .4byte NAMED_HORNET_MAP
.L_pool_06029D7C:
    .4byte NAMED_WOLF_SIZE
.L_pool_06029D80:
    .4byte NAMED_WOLF_CHARS
.L_pool_06029D84:
    .4byte NAMED_WOLF_MAP
.L_pool_06029D88:
    .4byte NAMED_MAGIC_SIZE
.L_pool_06029D8C:
    .4byte NAMED_MAGIC_CHARS
.L_pool_06029D90:
    .4byte NAMED_MAGIC_MAP
.L_pool_06029D94:
    .4byte NAMED_MAX_SIZE
.L_pool_06029D98:
    .4byte NAMED_MAX_CHARS
.L_pool_06029D9C:
    .4byte NAMED_MAX_MAP
.L_pool_06029DA0:
    .4byte NAMED_ORIOLE_SIZE
.L_pool_06029DA4:
    .4byte NAMED_ORIOLE_CHARS
.L_pool_06029DA8:
    .4byte NAMED_ORIOLE_MAP
.L_pool_06029DAC:
    .4byte NAMED_PHOENIX_SIZE
.L_pool_06029DB0:
    .4byte NAMED_PHOENIX_CHARS
.L_pool_06029DB4:
    .4byte NAMED_PHOENIX_MAP
.L_pool_06029DB8:
    .4byte NAMED_DAYTONA_SIZE
.L_pool_06029DBC:
    .4byte NAMED
.L_pool_06029DC0:
    .4byte NAMED_DAYTONA_MAP
.L_06029DC4:
    mov.l .L_pool_06029FC4, r2
    mov.l @r2, r6
    mov.l .L_pool_06029FC8, r4
    jsr @r11
    mov r14, r5
    mov #0x20, r3
    mov.l .L_pool_06029FCC, r4
    mov #0x2A, r7
    mov.l r12, @-r15
    mov #0x16, r6
    mov.l r14, @-r15
    mov.l r9, @-r15
    mov.l r3, @-r15
    bra .L_06029DFE
    mov r13, r5
.L_06029DE2:
    mov.l .L_pool_06029FD0, r3
    mov.l .L_pool_06029FD4, r4
    mov.l @r3, r6
    jsr @r11
    mov r14, r5
    mov.l r12, @-r15
    mov #0x20, r2
    mov.l .L_pool_06029FD8, r4
    mov #0x2A, r7
    mov.l r14, @-r15
    mov #0x16, r6
    mov.l r9, @-r15
    mov r13, r5
    mov.l r2, @-r15
.L_06029DFE:
    jsr @r10
    nop
    add #0x10, r15
.L_06029E04:
    lds.l @r15+, pr
    mov.l @r15+, r9
    mov.l @r15+, r10
    mov.l @r15+, r11
    mov.l @r15+, r12
    mov.l @r15+, r13
    rts
    mov.l @r15+, r14
