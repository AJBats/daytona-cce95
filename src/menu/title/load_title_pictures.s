/* load_title_pictures: CCE's 06028746-06028807
 * Copies the title picture, its map and colours, and the letters of the line below it to VDP2. */
    .global load_title_pictures
load_title_pictures:
    mov.l r14, @-r15
    mov.l r13, @-r15
    sts.l pr, @-r15
    mov.l .L_pool_060287D0, r3
    mov.l .L_pool_060287D4, r5
    mov.l .L_pool_060287D8, r4
    mov.l .L_copy_bytes_060287DC, r2
    jsr @r2
    mov.l @r3, r6
    mov.w .L_wpool_060287BC, r13
    mov.l .L_pool_060287D4, r7
    mov.l .L_pool_060287E0, r6
    mov.l .L_pool_060287E4, r5
    mov.l .L_pool_060287E8, r4
    mov.l .L_put_full_map_060287EC, r3
    jsr @r3
    mov.l r13, @-r15
    mov.l .L_load_colours_060287F0, r14
    mov r13, r6
    mov.l .L_pool_060287F4, r4
    jsr @r14
    mov r13, r5
    mov #0x10, r6
    mov.l .L_pool_060287F8, r4
    jsr @r14
    mov r6, r5
    mov #0x10, r6
    mov.l .L_pool_060287F8, r4
    jsr @r14
    mov #0x20, r5
    mov.l .L_pool_060287FC, r2
    mov.l .L_pool_060287C0, r5
    mov.l .L_pool_06028800, r4
    mov.l .L_copy_bytes_060287DC, r3
    jsr @r3
    mov.l @r2, r6
    mov #0x30, r2
    mov.l .L_pool_060287C0, r3
    mov #0x4, r1
    mov.l .L_pool_060287C4, r5
    mov #0x23, r7
    mov.l .L_pool_060287C8, r4
    mov.l r2, @-r15
    mov.l r3, @-r15
    mov #0x1E, r3
    mov.l .L_draw_picture_060287CC, r2
    mov.l r1, @-r15
    mov.l r3, @-r15
    jsr @r2
    mov #0x1C, r6
    add #0x14, r15
    mov.l .L_pool_06028804, r4
    mov #0x10, r6
    jsr @r14
    mov #0x30, r5
    lds.l @r15+, pr
    mov.l @r15+, r13
    rts
    mov.l @r15+, r14
.L_wpool_060287BC:
    .2byte 0x0100
    .2byte 0xFFFF
    .balign 4
.L_pool_060287C0:
    .4byte CHARS_TEXT
.L_pool_060287C4:
    .4byte MAP_NBG2
.L_pool_060287C8:
    .4byte TITLED_PRESS_START_MAP
.L_draw_picture_060287CC:
    .4byte draw_picture
.L_pool_060287D0:
    .4byte TITLED_TITLE_SIZE
.L_pool_060287D4:
    .4byte CHARS_BACK
.L_pool_060287D8:
    .4byte TITLED
.L_copy_bytes_060287DC:
    .4byte copy_bytes
.L_pool_060287E0:
    .4byte MAP_NBG0_RIGHT
.L_pool_060287E4:
    .4byte MAP_NBG0
.L_pool_060287E8:
    .4byte TITLED_TITLE_MAP
.L_put_full_map_060287EC:
    .4byte put_full_map
.L_load_colours_060287F0:
    .4byte load_colours
.L_pool_060287F4:
    .4byte TITLED_TITLE_COLOURS
.L_pool_060287F8:
    .4byte TITLED_MODES_COLOURS
.L_pool_060287FC:
    .4byte TITLED_PRESS_START_SIZE
.L_pool_06028800:
    .4byte TITLED_PRESS_START_CHARS
.L_pool_06028804:
    .4byte TITLED_PRESS_START_COLOURS
