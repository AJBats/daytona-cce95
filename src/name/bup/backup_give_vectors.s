/* backup_give_vectors: CCE's 06040936-06040947
 * Puts the old pointers back. */
    .global backup_give_vectors
backup_give_vectors:
    mov.l .L_backup_vector_1_06040964, r2
    mov.l .L_pool_06040960, r1
    mov.l @r2, r3
    mov.l .L_pool_06040970, r2
    mov.l r3, @r1
    mov.l .L_backup_vector_2_0604096C, r3
    mov.l @r3, r0
    rts
    mov.l r0, @r2
