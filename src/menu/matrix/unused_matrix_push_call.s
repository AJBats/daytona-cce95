/* unused_matrix_push_call: CCE's 06037B48-06037B57
 * Calls matrix_push. Nothing calls it. */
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
