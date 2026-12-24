/* unused_matrix_rotate_y_exact: CCE's 0602D578-0602D597
 * The same about y. It goes on, its registers still on the stack, in unused_matrix_rotate_y at
 * 0602D404. */
    .global unused_matrix_rotate_y_exact
unused_matrix_rotate_y_exact:
    mov r5, r0
    sts.l pr, @-r15
    mov.l r4, @-r15
    mov.l r0, @-r15
    mov.l .L_unused_sine_exact_0602D5B8, r1
    jsr @r1
    mov r0, r4
    mov r0, r5
    mov.l @r15+, r0
    mov.l .L_unused_cosine_exact_0602D5BC, r1
    jsr @r1
    mov r0, r4
    mov r0, r6
    mov.l @r15+, r4
    bra .L_0602D3F8
    lds.l @r15+, pr
