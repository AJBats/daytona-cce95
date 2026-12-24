/* backup_give_vectors: CCE's 0603EC42-0603EC53
 * Puts the old pointers back. */
    .global backup_give_vectors
backup_give_vectors:
    mov.l .L_pool_0603EC70, r2
    mov.l .L_pool_0603EC6C, r1
    mov.l @r2, r3
    mov.l .L_pool_0603EC7C, r2
    mov.l r3, @r1
    mov.l .L_pool_0603EC78, r3
    mov.l @r3, r0
    rts
    mov.l r0, @r2
