/* FUN_06037FD8: CCE's 06037FD8-06037FFF
 * It goes on, its registers still on the stack, in unused_matrix_rotate_z at 06037EB8. Nothing in
 * the program leads here. */
    .global FUN_06037FD8
FUN_06037FD8:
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
    bra .L_06037EAC
    lds.l @r15+, pr
    .balign 4
.L_unused_sine_exact_06037FF8:
    .4byte unused_sine_exact
.L_unused_cosine_exact_06037FFC:
    .4byte unused_cosine_exact
