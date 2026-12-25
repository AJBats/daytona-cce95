/* unused_matrix_view_call: CCE's 0602D4F8-0602D509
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
