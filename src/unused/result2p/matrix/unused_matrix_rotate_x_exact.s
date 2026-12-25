/* unused_matrix_rotate_x_exact: CCE's 0602A614-0602A633
 * matrix_rotate_x with the sine and cosine worked out by a series. It goes on, its registers still
 * on the stack, in unused_matrix_rotate_x at 0602A448. */
    .global unused_matrix_rotate_x_exact
unused_matrix_rotate_x_exact:
    mov r5, r0
    sts.l pr, @-r15
    mov.l r4, @-r15
    mov.l r0, @-r15
    mov.l .L_unused_sine_exact_0602A674, r1
    jsr @r1
    mov r0, r4
    mov r0, r5
    mov.l @r15+, r0
    mov.l .L_unused_cosine_exact_0602A678, r1
    jsr @r1
    mov r0, r4
    mov r0, r6
    mov.l @r15+, r4
    bra .L_0602A43C
    lds.l @r15+, pr
