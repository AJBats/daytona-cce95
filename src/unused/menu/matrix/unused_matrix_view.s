/* unused_matrix_view: CCE's 06037F5C-06037F97
 * Makes a view matrix from the camera record at r8: turns back by its three angles and moves back
 * by its position. Only the two unused calls reach it. */
    .global unused_matrix_view
unused_matrix_view:
    mov.l .L_matrix_stack_master_06037F94, r4
unused_matrix_view_at:
    sts.l pr, @-r15
    bsr matrix_identity
    nop
    mov.w @(16, r8), r0
    bsr unused_matrix_rotate_z
    neg r0, r0
    mov.w @(12, r8), r0
    bsr unused_matrix_rotate_x
    neg r0, r0
    mov.w @(14, r8), r0
    bsr unused_matrix_rotate_y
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
    bsr unused_matrix_translate_by
    mov r15, r5
    add #0xC, r15
    lds.l @r15+, pr
    rts
    nop
    .balign 4
.L_matrix_stack_master_06037F94:
    .4byte matrix_stack_master
