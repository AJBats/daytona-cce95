/* FUN_06028F88: CCE's 06028F88-06028FAB
 * Nothing in the program leads here. */
    .global FUN_06028F88
FUN_06028F88:
    mov.l .L_result_answer_06028FA8, r2
    mov #0x0, r3
    bra copy_lap_times
    mov.b r3, @r2
.L_wpool_06028F90:
    .2byte 0x0190
.L_wpool_06028F92:
    .2byte 0x1E00
    .balign 4
.L_countdown_column_06028F94:
    .4byte countdown_column
.L_divide_long_06028F98:
    .4byte divide_long
.L_countdown_digits_06028F9C:
    .4byte countdown_digits
.L_put_box_06028FA0:
    .4byte put_box
.L_pool_06028FA4:
    .4byte main_divide_long
.L_result_answer_06028FA8:
    .4byte result_answer
