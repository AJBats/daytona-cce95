/* draw_option_rows: CCE's 060322B8-06032377
 * VBlank routine, once: draws the 48 entries of the options page. */
    .global draw_option_rows
draw_option_rows:
    mov.l r14, @-r15
    mov.l r13, @-r15
    mov.l r12, @-r15
    mov #0x3, r12
    mov.l r11, @-r15
    mov.l r10, @-r15
    mov.l r9, @-r15
    mov #0x0, r9
    mov.l .L_option_rows_06032360, r14
    mov.l r8, @-r15
    sts.l pr, @-r15
    mov.l .L_draw_picture_06032364, r8
    mov.l .L_pool_06032368, r10
    mov.l .L_pool_0603236C, r11
.L_060322D4:
    mov.w @(8, r14), r0
    mov r11, r5
    mov r14, r13
    extu.w r0, r0
    mov.l r0, @-r15
    mov.l r10, @-r15
    mov.l r12, @-r15
    mov.b @(10, r13), r0
    extu.b r0, r0
    mov.l r0, @-r15
    mov.w @(6, r13), r0
    extu.w r0, r7
    mov.w @(4, r13), r0
    extu.w r0, r6
    add #0x14, r6
    jsr @r8
    mov.l @r13, r4
    add #0xC, r14
    mov.w @(8, r14), r0
    mov r11, r5
    mov r14, r13
    extu.w r0, r0
    mov.l r0, @-r15
    mov.l r10, @-r15
    mov.l r12, @-r15
    mov.b @(10, r13), r0
    extu.b r0, r0
    mov.l r0, @-r15
    mov.w @(6, r13), r0
    extu.w r0, r7
    mov.w @(4, r13), r0
    extu.w r0, r6
    add #0x14, r6
    jsr @r8
    mov.l @r13, r4
    add #0x20, r15
    add #0x2, r9
    /* == Ultimate: arcade_skill, ultimate_settings == */
    mov #0x30, r3  /* was 44 entries */
    cmp/hs r3, r9
    bf/s .L_060322D4
    add #0xC, r14
    mov.l .L_draw_option_rows_06032370, r4
    lds.l @r15+, pr
    mov.l @r15+, r8
    mov.l .L_pool_06032374, r3
    mov.l @r15+, r9
    mov.l @r15+, r10
    mov.l @r15+, r11
    mov.l @r15+, r12
    mov.l @r15+, r13
    jmp @r3
    mov.l @r15+, r14
.L_wpool_0603233C:
    .2byte 0x0200
    .2byte 0xFFFF
    .balign 4
.L_pool_06032340:
    .4byte CHARS_PICTURE
.L_pool_06032344:
    .4byte MAP_NBG1
.L_clear_box_256_06032348:
    .4byte clear_box_256
.L_put_box_256_0603234C:
    .4byte put_box_256
.L_pool_06032350:
    .4byte main_pad_types
.L_pool_06032354:
    .4byte OPT_PAD_02_MAP
.L_pool_06032358:
    .4byte OPT_PAD_13_MAP
.L_pool_0603235C:
    .4byte OPT_PAD_16_MAP
.L_option_rows_06032360:
    .4byte option_rows
.L_draw_picture_06032364:
    .4byte draw_picture
.L_pool_06032368:
    .4byte CHARS_OPTIONS
.L_pool_0603236C:
    .4byte MAP_NBG2
.L_draw_option_rows_06032370:
    .4byte draw_option_rows
.L_pool_06032374:
    .4byte main_remove_vblank_routine
