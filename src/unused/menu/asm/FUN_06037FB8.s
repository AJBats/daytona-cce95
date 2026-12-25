/* FUN_06037FB8: CCE's 06037FB8-06037FD7
 * It goes on, its registers still on the stack, in unused_matrix_rotate_y at 06037E44. Nothing in
 * the program leads here. */
    .global FUN_06037FB8
FUN_06037FB8:
    mov r5, r0
    sts.l pr, @-r15
    mov.l r4, @-r15
    mov.l r0, @-r15
    mov.l .L_unused_sine_exact_06037FF8, r1
    jsr @r1
    mov r0, r4
    mov r0, r5
    mov.l @r15+, r0
    mov.l .L_unused_cosine_exact_06037FFC, r1
    jsr @r1
    mov r0, r4
    mov r0, r6
    mov.l @r15+, r4
    bra .L_06037E38
    lds.l @r15+, pr
