/* unused_matrix_rotate_y_exact: CCE's 06045218-06045237
 * The same about y. Nothing calls it. */
    .global unused_matrix_rotate_y_exact
unused_matrix_rotate_y_exact:
    mov r5, r0
    sts.l pr, @-r15
    mov.l r4, @-r15
    mov.l r0, @-r15
    mov.l .L_unused_sine_exact_06045258, r1
    jsr @r1
    mov r0, r4
    mov r0, r5
    mov.l @r15+, r0
    mov.l .L_unused_cosine_exact_0604525C, r1
    jsr @r1
    mov r0, r4
    mov r0, r6
    mov.l @r15+, r4
    bra xref_06045098
    lds.l @r15+, pr
