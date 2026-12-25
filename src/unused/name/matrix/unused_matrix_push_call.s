/* unused_matrix_push_call: CCE's 06032EA0-06032EAF
 * Calls matrix_push. */
    .global unused_matrix_push_call
unused_matrix_push_call:
    sts.l pr, @-r15
    bsr unused_matrix_push
    nop
    mov r4, r0
    lds.l @r15+, pr
    rts
    nop
    nop
