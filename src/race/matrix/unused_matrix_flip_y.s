/* unused_matrix_flip_y: CCE's 06044FC8-06044FDB
 * Negates the matrix's y column. Nothing calls it. */
    .global unused_matrix_flip_y
unused_matrix_flip_y:
    mov.l @(4, r4), r0
    mov.l @(20, r4), r1
    mov.l @(36, r4), r2
    neg r0, r0
    neg r1, r1
    neg r2, r2
    mov.l r0, @(4, r4)
    mov.l r1, @(20, r4)
    rts
    mov.l r2, @(36, r4)
