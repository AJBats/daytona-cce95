/* unused_matrix_view_call: CCE's 06033290-060332A1
 * Calls matrix_view. */
    .global unused_matrix_view_call
unused_matrix_view_call:
    sts.l pr, @-r15
    mov.l r8, @-r15
    bsr unused_matrix_view
    mov r4, r8
    mov r4, r0
    mov.l @r15+, r8
    lds.l @r15+, pr
    rts
    nop
