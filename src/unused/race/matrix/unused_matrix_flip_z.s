/* unused_matrix_flip_z: CCE's 06044FDC-06044FEF
 * Negates the matrix's z column, but stores the last of it over the position. Nothing calls it. */
    .global unused_matrix_flip_z
unused_matrix_flip_z:
    mov.l @(8, r4), r0
    mov.l @(24, r4), r1
    mov.l @(40, r4), r2
    neg r0, r0
    neg r1, r1
    neg r2, r2
    mov.l r0, @(8, r4)
    mov.l r1, @(24, r4)
    rts
    mov.l r2, @(44, r4)
