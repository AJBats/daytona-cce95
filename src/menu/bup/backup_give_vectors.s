/* backup_give_vectors: CCE's 06057A4E-06057A5F
 * Puts the old pointers back. */
    .global backup_give_vectors
backup_give_vectors:
    mov.l .L_backup_vector_1_06057A7C, r2
    mov.l .L_pool_06057A78, r1
    mov.l @r2, r3
    mov.l .L_pool_06057A88, r2
    mov.l r3, @r1
    mov.l .L_backup_vector_2_06057A84, r3
    mov.l @r3, r0
    rts
    mov.l r0, @r2
