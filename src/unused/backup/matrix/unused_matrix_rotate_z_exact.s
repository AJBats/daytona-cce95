/* unused_matrix_rotate_z_exact: CCE's 0602D598-0602D5BF
 * The same about z. It goes on, its registers still on the stack, in unused_matrix_rotate_z at
 * 0602D478. */
    .global unused_matrix_rotate_z_exact
unused_matrix_rotate_z_exact:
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
    bra .L_0602D46C
    lds.l @r15+, pr
    .balign 4
.L_unused_sine_exact_0602D5B8:
    .4byte unused_sine_exact
.L_unused_cosine_exact_0602D5BC:
    .4byte unused_cosine_exact
