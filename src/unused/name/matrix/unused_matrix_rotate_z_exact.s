/* unused_matrix_rotate_z_exact: CCE's 06033330-06033357
 * The same about z. It goes on, its registers still on the stack, in matrix_rotate_z at 06033210. */
    .global unused_matrix_rotate_z_exact
unused_matrix_rotate_z_exact:
    mov r5, r0
    sts.l pr, @-r15
    mov.l r4, @-r15
    mov.l r0, @-r15
    mov.l .L_unused_sine_exact_06033350, r1
    jsr @r1
    mov r0, r4
    mov r0, r5
    mov.l @r15+, r0
    mov.l .L_unused_cosine_exact_06033354, r1
    jsr @r1
    mov r0, r4
    mov r0, r6
    mov.l @r15+, r4
    bra .L_06033204
    lds.l @r15+, pr
    .balign 4
.L_unused_sine_exact_06033350:
    .4byte unused_sine_exact
.L_unused_cosine_exact_06033354:
    .4byte unused_cosine_exact
