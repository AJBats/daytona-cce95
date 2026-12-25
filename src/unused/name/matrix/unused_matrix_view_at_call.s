/* unused_matrix_view_at_call: CCE's 060332A2-060332B3
 * Calls matrix_view_at. */
    .global unused_matrix_view_at_call
unused_matrix_view_at_call:
    sts.l pr, @-r15
    mov.l r8, @-r15
    bsr unused_matrix_view_at
    mov r5, r8
    mov r4, r0
    mov.l @r15+, r8
    lds.l @r15+, pr
    rts
    nop
