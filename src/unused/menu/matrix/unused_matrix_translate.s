/* unused_matrix_translate: CCE's 06037BC8-06037BDB
 * Moves the matrix at r4 by r5, r6, r7 along its own axes. */
    .global unused_matrix_translate
unused_matrix_translate:
    sts.l pr, @-r15
    mov.l r7, @-r15
    mov.l r6, @-r15
    mov.l r5, @-r15
    bsr unused_matrix_translate_by
    mov r15, r5
    add #0xC, r15
    lds.l @r15+, pr
    rts
    nop
