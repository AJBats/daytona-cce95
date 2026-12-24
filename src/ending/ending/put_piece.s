/* put_piece: CCE's 060280E4-0602816B
 * Copies a map of r6 x r7 cells from r4 to r5 in the big map, adding the word on the stack to each. */
    .global put_piece
put_piece:
    mov.l r12, @-r15
    mov.l r11, @-r15
    mov.l r10, @-r15
    mov #0x0, r11
    mov.l r9, @-r15
    mov.l r8, @-r15
    mov.w @(22, r15), r0
    mov r0, r8
    mov.w .L_wpool_0602812E, r9
    bra .L_06028118
    mov r11, r12
.L_060280FA:
    mov r5, r10
    extu.w r6, r0
    cmp/pl r0
    bf/s .L_06028114
    mov r11, r1
.L_06028104:
    mov.w @r4+, r2
    add #0x1, r1
    add r8, r2
    extu.w r1, r3
    mov.w r2, @r10
    cmp/ge r0, r3
    bf/s .L_06028104
    add #0x2, r10
.L_06028114:
    add r9, r5
    add #0x1, r12
.L_06028118:
    extu.w r12, r3
    extu.w r7, r2
    cmp/ge r2, r3
    bf .L_060280FA
    mov.l @r15+, r8
    mov.l @r15+, r9
    mov.l @r15+, r10
    mov.l @r15+, r11
    rts
    mov.l @r15+, r12
.L_wpool_0602812C:
    .2byte 0x18B0
.L_wpool_0602812E:
    .2byte 0x0100
    .balign 4
.L_roll_y_2_06028130:
    .4byte roll_y_2
.L_roll_y_06028134:
    .4byte roll_y
.L_setup_screen_06028138:
    .4byte setup_screen
.L_pool_0602813C:
    .4byte 0x00220000
.L_end_data_file_06028140:
    .4byte end_data_file
.L_pool_06028144:
    .4byte main_load_blocks
.L_pool_06028148:
    .4byte 0x0001F400
.L_credit_pieces_0602814C:
    .4byte credit_pieces
.L_pool_06028150:
    .4byte main_play_cd_once
.L_start_fade_in_06028154:
    .4byte start_fade_in
.L_set_nbg0_scroll_06028158:
    .4byte set_nbg0_scroll
.L_fill_nbg0_row_0602815C:
    .4byte fill_nbg0_row
.L_set_nbg1_scroll_06028160:
    .4byte set_nbg1_scroll
.L_fill_nbg1_row_06028164:
    .4byte fill_nbg1_row
.L_fade_step_06028168:
    .4byte fade_step
