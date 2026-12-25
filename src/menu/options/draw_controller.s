/* draw_controller: CCE's 060321D8-060322B7
 * Draws the picture of pad r4 by its type (02, 13 or 15, 16). */
    .global draw_controller
draw_controller:
    mov.l r14, @-r15
    mov.l r13, @-r15
    mov.l r12, @-r15
    mov.l r11, @-r15
    mov.l r10, @-r15
    mov.l r9, @-r15
    mov.l r8, @-r15
    sts.l pr, @-r15
    add #-0x4, r15
    mov.b r4, @r15
    mov.b @r15, r3
    tst r3, r3
    bf .L_06032228
    bra .L_0603222A
    mov #0xC, r14
    .2byte 0xFFFF
    .balign 4
.L_sound_test_entry_060321F8:
    .4byte sound_test_entry
.L_sound_test_letters_060321FC:
    .4byte sound_test_letters
.L_pool_06032200:
    .4byte OPT_TESTS_SIZE
.L_pool_06032204:
    .4byte CHARS_TEXT + 0x1000
.L_pool_06032208:
    .4byte OPT_TESTS_CHARS
.L_copy_bytes_0603220C:
    .4byte copy_bytes
.L_pool_06032210:
    .4byte OPT_TESTS_2_SIZE
.L_pool_06032214:
    .4byte OPT_TESTS_2_CHARS
.L_sound_test_row_06032218:
    .4byte sound_test_row
.L_sound_test_names_0603221C:
    .4byte sound_test_names
.L_pool_06032220:
    .4byte main_divide_long
.L_sound_test_name_x_06032224:
    .4byte sound_test_name_x
.L_06032228:
    mov #0x21, r14
.L_0603222A:
    mov r14, r7
    mov.l .L_clear_box_256_06032348, r2
    mov #0x4C, r6
    mov.l .L_pool_06032340, r11
    mov r14, r5
    mov.l .L_pool_06032344, r12
    add #0x14, r7
    mov.w .L_wpool_0603233C, r13
    mov.l r13, @-r15
    mov.l r11, @-r15
    mov.l r12, @-r15
    jsr @r2
    mov #0x2C, r4
    mov.l .L_put_box_256_0603234C, r9
    add #0xC, r15
    mov.l .L_pool_06032350, r1
    mov #0x14, r8
    mov.b @r15, r0
    extu.b r0, r0
    mov.b @(r0, r1), r0
    extu.b r0, r0
    cmp/eq #0x2, r0
    bt/s .L_0603226A
    mov #0x20, r10
    cmp/eq #0x13, r0
    bt .L_0603227C
    cmp/eq #0x15, r0
    bt .L_0603227C
    cmp/eq #0x16, r0
    bt .L_0603228E
    bra .L_060322A4
    nop
.L_0603226A:
    mov r14, r7
    mov.l .L_pool_06032354, r4
    mov #0x2C, r6
    mov.l r13, @-r15
    mov.l r11, @-r15
    mov.l r8, @-r15
    mov.l r10, @-r15
    bra .L_0603229E
    mov r12, r5
.L_0603227C:
    mov.l r13, @-r15
    mov r14, r7
    mov.l .L_pool_06032358, r4
    mov #0x2C, r6
    mov.l r11, @-r15
    mov.l r8, @-r15
    mov.l r10, @-r15
    bra .L_0603229E
    mov r12, r5
.L_0603228E:
    mov r14, r7
    mov.l .L_pool_0603235C, r4
    mov #0x2C, r6
    mov.l r13, @-r15
    mov r12, r5
    mov.l r11, @-r15
    mov.l r8, @-r15
    mov.l r10, @-r15
.L_0603229E:
    jsr @r9
    nop
    add #0x10, r15
.L_060322A4:
    add #0x4, r15
    lds.l @r15+, pr
    mov.l @r15+, r8
    mov.l @r15+, r9
    mov.l @r15+, r10
    mov.l @r15+, r11
    mov.l @r15+, r12
    mov.l @r15+, r13
    rts
    mov.l @r15+, r14
