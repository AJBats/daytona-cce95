/* ultimate_page: ours, not in CCE
 * Options > ULTIMATE SETTINGS: a page of our own settings, made from the table tools/options_ultimate.py
 * puts at OPT_ULTIMATE, so a new row needs nothing here. Up and down move, left and right step a
 * setting, A or C on EXIT leaves, and so do B and Start. */

/* The block's head */
    .set ULTIMATE_CHARS, 0x00  /* l: the characters behind the options' */
    .set ULTIMATE_CHARS_SIZE, 0x04  /* l */
    .set ULTIMATE_HEAD_CHARS, 0x08  /* l: the heading's */
    .set ULTIMATE_HEAD_CHARS_SIZE, 0x0C  /* l */
    .set ULTIMATE_HEAD_MAP, 0x10  /* l: 5 rows of cells */
    .set ULTIMATE_HEAD_WIDTH, 0x14  /* w */
    .set ULTIMATE_HEAD_X, 0x16  /* w */
    .set ULTIMATE_ROWS, 0x18  /* l: the rows */
    .set ULTIMATE_COUNT, 0x1C  /* w: how many, with EXIT, the last */
/* A row */
    .set ROW_MAP, 0x00  /* l: the label's cells */
    .set ROW_WIDTH, 0x04  /* b */
    .set ROW_Y, 0x05  /* b */
    .set ROW_VALUES, 0x06  /* b: how many values */
    .set ROW_SETTING, 0x08  /* l: the setting's byte */
    .set ROW_LAST, 0x0C  /* l: the byte that is 1 for the last value, or 0 */
    .set ROW_BOXES, 0x10  /* l: a value: l its cells, b its column, b its width, w 0 */
    .set ROW_SIZE, 0x14

    .balign 4
    .global ultimate_page
ultimate_page:
    mov.l r14, @-r15
    mov.l r13, @-r15
    mov.l r12, @-r15
    mov.l r11, @-r15
    mov.l r10, @-r15
    mov.l r9, @-r15
    mov.l r8, @-r15
    sts.l pr, @-r15
    mov.l .L_ultimate_block, r13
    mov.l .L_ultimate_cursor, r14
    mov.l .L_ultimate_step, r1
    mov.b @r1, r0
    tst r0, r0
    bf .L_ultimate_input
    /* the page opens */
    mov #0x5, r0
    mov.b r0, @r1
    mov #0x0, r0
    mov.b r0, @r14
    mov.l .L_ultimate_clear_layers, r3
    jsr @r3
    nop
    mov.l @(ULTIMATE_HEAD_CHARS, r13), r4
    mov.l .L_ultimate_chars_text, r5
    mov.l .L_ultimate_copy_bytes, r3
    jsr @r3
    mov.l @(ULTIMATE_HEAD_CHARS_SIZE, r13), r6
    mov.w .L_ultimate_head_colours, r0
    mov.l r0, @-r15
    mov.l .L_ultimate_chars_text, r0
    mov.l r0, @-r15
    mov #0x5, r0
    mov.l r0, @-r15
    mov.w @(ULTIMATE_HEAD_WIDTH, r13), r0
    mov.l r0, @-r15
    mov.w @(ULTIMATE_HEAD_X, r13), r0
    mov r0, r6
    mov.l @(ULTIMATE_HEAD_MAP, r13), r4
    mov.l .L_ultimate_map_head, r5
    mov.l .L_ultimate_draw_picture, r3
    jsr @r3
    mov #0x6, r7
    bra .L_ultimate_draw
    add #0x10, r15

.L_ultimate_input:
    mov.b @r14, r0
    mov #ROW_SIZE, r1
    mulu.w r1, r0
    mov.l @(ULTIMATE_ROWS, r13), r12
    sts macl, r1
    add r1, r12  /* the cursor's row */
    mov.l .L_ultimate_pads, r1
    mov.w @(4, r1), r0  /* pressed, and again while held */
    extu.w r0, r11
    mov.w @(2, r1), r0  /* pressed */
    extu.w r0, r10
    mov.w .L_ultimate_up, r0
    tst r0, r11
    bf .L_ultimate_go_up
    mov.w .L_ultimate_down, r0
    tst r0, r11
    bf .L_ultimate_go_down
    mov.w .L_ultimate_b_start, r0
    tst r0, r10
    bf .L_ultimate_leave
    mov.b @(ROW_VALUES, r12), r0
    tst r0, r0
    bt .L_ultimate_on_exit
    mov #-1, r9
    mov.w .L_ultimate_left, r0
    tst r0, r11
    bf .L_ultimate_step_value
    mov #1, r9
    mov.w .L_ultimate_right, r0
    extu.w r0, r0
    tst r0, r11
    bt .L_ultimate_done
.L_ultimate_step_value:
    bsr ultimate_value
    mov r12, r4
    add r9, r0
    mov r0, r5
    mov.b @(ROW_VALUES, r12), r0
    cmp/eq r0, r5
    bf .L_ultimate_not_past
    mov #0x0, r5
.L_ultimate_not_past:
    cmp/pz r5
    bt .L_ultimate_set
    mov r0, r5
    add #-0x1, r5
.L_ultimate_set:
    /* the value in r5 goes to the setting */
    mov.l @(ROW_LAST, r12), r1
    tst r1, r1
    bt .L_ultimate_set_plain
    add #-0x1, r0
    cmp/eq r0, r5
    movt r0
    mov.b r0, @r1
    bt .L_ultimate_moved
.L_ultimate_set_plain:
    mov.l @(ROW_SETTING, r12), r1
    bra .L_ultimate_moved
    mov.b r5, @r1
.L_ultimate_go_up:
    mov.b @r14, r0
    tst r0, r0
    bf/s .L_ultimate_cursor_set
    add #-0x1, r0
    mov.w @(ULTIMATE_COUNT, r13), r0
    bra .L_ultimate_cursor_set
    add #-0x1, r0
.L_ultimate_go_down:
    mov.w @(ULTIMATE_COUNT, r13), r0
    mov r0, r1
    mov.b @r14, r0
    add #0x1, r0
    cmp/ge r1, r0
    bf .L_ultimate_cursor_set
    mov #0x0, r0
.L_ultimate_cursor_set:
    mov.b r0, @r14
.L_ultimate_moved:
    mov #0x1, r6
    mov #0x1, r5
    mov.l .L_ultimate_play_sound, r3
    jsr @r3
    mov #0x0, r4
.L_ultimate_draw:
    bsr draw_ultimate_rows
    nop
.L_ultimate_done:
    lds.l @r15+, pr
    mov.l @r15+, r8
    mov.l @r15+, r9
    mov.l @r15+, r10
    mov.l @r15+, r11
    mov.l @r15+, r12
    mov.l @r15+, r13
    rts
    mov.l @r15+, r14
.L_ultimate_on_exit:
    mov.w .L_ultimate_a_c, r0
    tst r0, r10
    bt .L_ultimate_done
.L_ultimate_leave:
    mov #0x0, r6
    mov #0x1, r5
    mov.l .L_ultimate_play_sound, r3
    jsr @r3
    mov #0x0, r4
    mov.l .L_ultimate_select_state, r1
    mov #0x5, r0
    mov.b r0, @r1
    mov.l .L_ultimate_clear_layers, r3
    jsr @r3
    nop
    mov.l .L_ultimate_light_option_rows, r3
    jsr @r3
    nop
    bra .L_ultimate_done
    nop
.L_ultimate_head_colours:
    .2byte 0x00C0
.L_ultimate_up:
    .2byte 0x1000
.L_ultimate_down:
    .2byte 0x2000
.L_ultimate_left:
    .2byte 0x4000
.L_ultimate_right:
    .2byte 0x8000
.L_ultimate_b_start:
    .2byte 0x0900
.L_ultimate_a_c:
    .2byte 0x0600
    .balign 4
.L_ultimate_block:
    .4byte OPT_ULTIMATE
.L_ultimate_cursor:
    .4byte ultimate_cursor
.L_ultimate_step:
    .4byte options_page_step
.L_ultimate_clear_layers:
    .4byte clear_layers
.L_ultimate_chars_text:
    .4byte CHARS_TEXT
.L_ultimate_copy_bytes:
    .4byte copy_bytes
.L_ultimate_map_head:
    .4byte MAP_NBG3
.L_ultimate_draw_picture:
    .4byte draw_picture
.L_ultimate_pads:
    .4byte main_pads
.L_ultimate_play_sound:
    .4byte main_play_sound
.L_ultimate_select_state:
    .4byte select_state
.L_ultimate_light_option_rows:
    .4byte light_option_rows

/* r0: which value the row r4 has. One the row doesn't know counts as its first. Uses r1. */
ultimate_value:
    mov.l @(ROW_LAST, r4), r1
    tst r1, r1
    bt .L_ultimate_value_plain
    mov.b @r1, r0
    tst r0, r0
    bt .L_ultimate_value_plain
    mov.b @(ROW_VALUES, r4), r0
    rts
    add #-0x1, r0
.L_ultimate_value_plain:
    mov.l @(ROW_SETTING, r4), r1
    mov.b @r1, r1
    extu.b r1, r1
    mov.b @(ROW_VALUES, r4), r0
    cmp/hs r0, r1
    bf .L_ultimate_value_known
    mov #0x0, r1
.L_ultimate_value_known:
    rts
    mov r1, r0

/* Draws the page's rows, lit as the other pages' are. */
draw_ultimate_rows:
    mov.l r14, @-r15
    mov.l r13, @-r15
    mov.l r12, @-r15
    mov.l r11, @-r15
    mov.l r10, @-r15
    mov.l r9, @-r15
    mov.l r8, @-r15
    sts.l pr, @-r15
    mov.l .L_ultimate_rows_block, r1
    mov.l @(ULTIMATE_ROWS, r1), r14
    mov.w @(ULTIMATE_COUNT, r1), r0
    mov r0, r13  /* rows left */
    mov.l .L_ultimate_rows_cursor, r1
    mov.b @r1, r12  /* 0 at the cursor's row */
.L_ultimate_row:
    mov.w .L_ultimate_label, r5
    tst r12, r12
    bf .L_ultimate_label_colour
    mov.w .L_ultimate_label_lit, r5
.L_ultimate_label_colour:
    mov.l @(ROW_MAP, r14), r4
    mov.b @(ROW_WIDTH, r14), r0
    mov r0, r7
    bsr draw_ultimate_box
    mov #0x0, r6
    mov.b @(ROW_VALUES, r14), r0
    tst r0, r0
    bt/s .L_ultimate_row_drawn
    mov r0, r11  /* values left */
    bsr ultimate_value
    mov r14, r4
    mov r0, r10  /* 0 at the chosen one */
    mov.l @(ROW_BOXES, r14), r9
.L_ultimate_box:
    mov.w .L_ultimate_plain, r5
    tst r10, r10
    bf .L_ultimate_box_colour
    mov.w .L_ultimate_label, r5
    tst r12, r12
    bf .L_ultimate_box_colour
    mov.w .L_ultimate_chosen_lit, r5
.L_ultimate_box_colour:
    mov.b @(4, r9), r0
    mov r0, r6
    mov.b @(5, r9), r0
    mov r0, r7
    bsr draw_ultimate_box
    mov.l @r9, r4
    add #0x8, r9
    dt r11
    bf/s .L_ultimate_box
    add #-0x1, r10
.L_ultimate_row_drawn:
    add #ROW_SIZE, r14
    dt r13
    bf/s .L_ultimate_row
    add #-0x1, r12
    lds.l @r15+, pr
    mov.l @r15+, r8
    mov.l @r15+, r9
    mov.l @r15+, r10
    mov.l @r15+, r11
    mov.l @r15+, r12
    mov.l @r15+, r13
    rts
    mov.l @r15+, r14
/* A box of the row r14: cells r4, palette r5, column r6 from the page's own, width r7. */
draw_ultimate_box:
    sts.l pr, @-r15
    mov.l r5, @-r15
    mov.l .L_ultimate_chars_options, r0
    mov.l r0, @-r15
    mov #0x3, r0
    mov.l r0, @-r15
    mov.l r7, @-r15
    add #0x14, r6
    mov.b @(ROW_Y, r14), r0
    mov.l .L_ultimate_map_rows, r5
    mov.l .L_ultimate_rows_draw_picture, r3
    jsr @r3
    mov r0, r7
    add #0x10, r15
    lds.l @r15+, pr
    rts
    nop
.L_ultimate_plain:
    .2byte 0x0080
.L_ultimate_label:
    .2byte 0x0090
.L_ultimate_chosen_lit:
    .2byte 0x00A0
.L_ultimate_label_lit:
    .2byte 0x00B0
    .balign 4
.L_ultimate_rows_block:
    .4byte OPT_ULTIMATE
.L_ultimate_rows_cursor:
    .4byte ultimate_cursor
.L_ultimate_chars_options:
    .4byte CHARS_OPTIONS
.L_ultimate_map_rows:
    .4byte MAP_NBG2
.L_ultimate_rows_draw_picture:
    .4byte draw_picture

/* Copies our characters behind the options' own in VRAM. The options' page has them for ULTIMATE
 * SETTINGS >, this one for all its rows; the sound page writes over them. */
    .global load_ultimate_chars
load_ultimate_chars:
    mov.l .L_ultimate_chars_block, r1
    mov.l @(ULTIMATE_CHARS, r1), r4
    mov.l @(ULTIMATE_CHARS_SIZE, r1), r6
    mov.l .L_ultimate_chars_size_at, r2
    mov.l @r2, r2
    mov.l .L_ultimate_chars_to, r5
    mov.l .L_ultimate_chars_copy_bytes, r3
    jmp @r3
    add r2, r5
    .balign 4
.L_ultimate_chars_block:
    .4byte OPT_ULTIMATE
.L_ultimate_chars_size_at:
    .4byte OPT_ROWS_SIZE
.L_ultimate_chars_to:
    .4byte CHARS_OPTIONS
.L_ultimate_chars_copy_bytes:
    .4byte copy_bytes
