/* unused_matrix_view: CCE's 060451BC-060451F7
 * Makes a view matrix from the camera record at r8: turns back by its three angles and moves back
 * by its position. Only the two unused calls reach it. */
    .global unused_matrix_view
unused_matrix_view:
    mov.l .L_pool_060451F4, r4
    /* unused_matrix_view_at (CCE's 060451BE): The same into the matrix at r4. */
    .global unused_matrix_view_at
unused_matrix_view_at:
xref_060451BE:
    sts.l pr, @-r15
    bsr matrix_identity
    nop
    mov.w @(16, r8), r0
    bsr matrix_rotate_z
    neg r0, r0
    mov.w @(12, r8), r0
    bsr matrix_rotate_x
    neg r0, r0
    mov.w @(14, r8), r0
    bsr matrix_rotate_y
    neg r0, r0
    mov.l @(0, r8), r5
    mov.l @(4, r8), r6
    mov.l @(8, r8), r7
    neg r5, r5
    neg r6, r6
    neg r7, r7
    mov.l r7, @-r15
    mov.l r6, @-r15
    mov.l r5, @-r15
    bsr matrix_translate_by
    mov r15, r5
    add #0xC, r15
    lds.l @r15+, pr
    rts
    nop
    .balign 4
.L_pool_060451F4:
    .4byte 0x0605410C
