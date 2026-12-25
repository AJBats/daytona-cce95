/* blink_rival_course_cursor: CCE's 0602EC26-0602ECFF
 * VBlank routine: moves the mark one column left and right. */
    .global blink_rival_course_cursor
blink_rival_course_cursor:
    mov #0x0, r6
    mov.l .L_rival_cursor_on_0602ECF4, r3
    mov #0xA, r5
    mov.l r14, @-r15
    mov.l r13, @-r15
    sts.l pr, @-r15
    mov.l .L_rival_course_place_0602ECEC, r13
    mov.l .L_rival_cursor_ticks_0602ECF0, r14
    mov.b @r3, r0
    tst r0, r0
    bt/s .L_0602EC74
    mov.l @r14, r4
    cmp/hs r5, r4
    bf .L_0602EC44
    mov.l r6, @r14
.L_0602EC44:
    mov.l @r14, r0
    tst r0, r0
    bf .L_0602EC5C
    bsr clear_rival_course_cursor
    nop
    mov.b @r13, r5
    shll2 r5
    add #0x1E, r5
    bsr draw_rival_course_cursor
    mov #0x27, r4
    bra .L_0602ECC6
    nop
.L_0602EC5C:
    mov.l @r14, r0
    cmp/eq #0x5, r0
    bf .L_0602ECC6
    bsr clear_rival_course_cursor
    nop
    mov.b @r13, r5
    shll2 r5
    add #0x1E, r5
    bsr draw_rival_course_cursor
    mov #0x28, r4
    bra .L_0602ECC6
    nop
.L_0602EC74:
    mov #0x3C, r1
    cmp/hs r1, r4
    bf .L_0602EC7C
    mov.l r6, @r14
.L_0602EC7C:
    mov.l @r14, r1
    mov.l .L_pool_0602ECF8, r3
    jsr @r3
    mov r5, r0
    tst r0, r0
    bf .L_0602ECC6
    mov.l @r14, r1
    mov.l .L_pool_0602ECFC, r2
    jsr @r2
    mov r5, r0
    cmp/eq #0x0, r0
    bt .L_0602ECA8
    cmp/eq #0x1, r0
    bt .L_0602ECB6
    cmp/eq #0x2, r0
    bt .L_0602ECA8
    cmp/eq #0x3, r0
    bt .L_0602ECB6
    cmp/eq #0x4, r0
    bt .L_0602ECA8
    bra .L_0602ECC6
    nop
.L_0602ECA8:
    bsr clear_rival_course_cursor
    nop
    mov.b @r13, r5
    shll2 r5
    add #0x1E, r5
    bra .L_0602ECC2
    mov #0x27, r4
.L_0602ECB6:
    bsr clear_rival_course_cursor
    nop
    mov #0x28, r4
    mov.b @r13, r5
    shll2 r5
    add #0x1E, r5
.L_0602ECC2:
    bsr draw_rival_course_cursor
    nop
.L_0602ECC6:
    mov.l @r14, r3
    add #0x1, r3
    mov.l r3, @r14
    lds.l @r15+, pr
    mov.l @r15+, r13
    rts
    mov.l @r15+, r14
    .balign 4
.L_pool_0602ECD4:
    .4byte SHARED_MODE
.L_pool_0602ECD8:
    .4byte MAP_NBG2
.L_clear_box_0602ECDC:
    .4byte clear_box
.L_pool_0602ECE0:
    .4byte CHARS_OTHER_CONSOLE
.L_pool_0602ECE4:
    .4byte XBAND_HAND_MAP
.L_draw_picture_0602ECE8:
    .4byte draw_picture
.L_rival_course_place_0602ECEC:
    .4byte rival_course_place
.L_rival_cursor_ticks_0602ECF0:
    .4byte rival_cursor_ticks
.L_rival_cursor_on_0602ECF4:
    .4byte rival_cursor_on
.L_pool_0602ECF8:
    .4byte main_modulo_unsigned
.L_pool_0602ECFC:
    .4byte main_divide_unsigned
