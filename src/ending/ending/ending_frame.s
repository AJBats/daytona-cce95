/* ending_frame: CCE's 06028000-060280E3
 * The staff roll, a frame at a time: at the first call (r4 not 0) it sets the screen up and lays
 * the credits out at 00220000, 128 cells to the row, from the 42 pieces of credit_pieces. Then it
 * moves both layers up a line a frame. Returns 1 when 18B0h lines have gone by, or when a button
 * has skipped the rest (skip_credits). The song is CCE's own, Crash & Burrn: track 35 on our disc,
 * where 22, its place on CCE's, holds Pounding Pavement '95. */
    .global ending_frame
ending_frame:
    mov.l r14, @-r15
    tst r4, r4
    mov.l r13, @-r15
    mov.l r12, @-r15
    mov.l r11, @-r15
    mov.l r10, @-r15
    mov.l r9, @-r15
    mov #0x0, r9
    mov.l .L_roll_y_2_06028130, r10
    mov.l r8, @-r15
    sts.l pr, @-r15
    mov.l .L_roll_y_06028134, r11
    bt/s .L_0602809A
    mov r9, r8
    mov.l .L_setup_screen_06028138, r3
    jsr @r3
    nop
    mov.l .L_pool_0602813C, r5
    mov.l .L_end_data_file_06028140, r4
    mov.l .L_pool_06028144, r2
    jsr @r2
    nop
    mov.l .L_pool_06028148, r5
    mov.l .L_pool_0602813C, r4
    bsr clear_words
    nop
    mov.l .L_credit_pieces_0602814C, r14
    mov r9, r12
.L_06028038:
    mov.w @(12, r14), r0
    mov r14, r13
    mov.l r0, @-r15
    mov r0, r2
    mov.l @(4, r13), r5
    mov.w @(10, r13), r0
    mov r0, r7
    mov.w @(8, r13), r0
    mov r0, r6
    bsr put_piece
    mov.l @r13, r4
    add #0x10, r14
    mov.w @(12, r14), r0
    mov r14, r13
    mov.l r0, @-r15
    mov r0, r2
    mov.l @(4, r13), r5
    mov.w @(10, r13), r0
    mov r0, r7
    mov.w @(8, r13), r0
    mov r0, r6
    bsr put_piece
    mov.l @r13, r4
    add #0x10, r14
    mov.w @(12, r14), r0
    mov r14, r13
    mov.l r0, @-r15
    mov r0, r2
    mov.l @(4, r13), r5
    mov.w @(10, r13), r0
    mov r0, r7
    mov.w @(8, r13), r0
    mov r0, r6
    bsr put_piece
    mov.l @r13, r4
    add #0xC, r15
    add #0x3, r12
    mov #0x2A, r2
    cmp/hs r2, r12
    bf/s .L_06028038
    add #0x10, r14
    mov.l r9, @r11
    mov.l r9, @r10
    mov.l .L_pool_06028150, r2
    jsr @r2
    mov #35, r4
    mov.l .L_start_fade_in_06028154, r3
    jsr @r3
    nop
.L_0602809A:
    mov.l @r11, r5
    mov.l .L_set_nbg0_scroll_06028158, r2
    jsr @r2
    mov #0x0, r4
    mov.l .L_fill_nbg0_row_0602815C, r3
    jsr @r3
    mov.l @r11, r4
    mov.l @r10, r5
    mov.l .L_set_nbg1_scroll_06028160, r2
    jsr @r2
    mov #0x0, r4
    mov.l .L_fill_nbg1_row_06028164, r3
    jsr @r3
    mov.l @r10, r4
    mov.l @r11, r2
    add #0x1, r2
    mov.l r2, @r11
    mov.l @r10, r3
    add #0x1, r3
    mov.l .L_fade_step_06028168, r2
    jsr @r2
    mov.l r3, @r10
    /* == Ultimate: skip_credits == */
    bsr skip_credits
    nop
    mov r0, r8
    mov.w .L_wpool_0602812C, r1
    mov.l @r11, r2
    cmp/ge r1, r2
    bf .L_060280D0
    mov #0x1, r8
.L_060280D0:
    lds.l @r15+, pr
    mov r8, r0
    mov.l @r15+, r8
    mov.l @r15+, r9
    mov.l @r15+, r10
    mov.l @r15+, r11
    mov.l @r15+, r12
    mov.l @r15+, r13
    rts
    mov.l @r15+, r14
