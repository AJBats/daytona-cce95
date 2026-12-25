/* unused_matrix_flip_x: CCE's 06037D54-06037D67
 * The same code as the backup program's unused_matrix_flip_x.
 * Nothing in the program leads here. */
    .global unused_matrix_flip_x
unused_matrix_flip_x:
    mov.l @(0, r4), r0
    mov.l @(16, r4), r1
    mov.l @(32, r4), r2
    neg r0, r0
    neg r1, r1
    neg r2, r2
    mov.l r0, @(0, r4)
    mov.l r1, @(16, r4)
    rts
    mov.l r2, @(32, r4)
