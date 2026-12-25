/* backup_take_vectors: CCE's 0604091E-06040935
 * Puts an empty routine in the BIOS pointers 06000340 and 06000344 and keeps the old ones. */
    .global backup_take_vectors
backup_take_vectors:
    mov.l .L_pool_06040960, r5
    mov.l .L_backup_vector_1_06040964, r2
    mov.l @r5, r3
    mov.l .L_backup_empty_routine_06040968, r4
    mov.l r3, @r2
    mov.l r4, @r5
    add #0x4, r5
    mov.l .L_backup_vector_2_0604096C, r1
    mov.l @r5, r3
    mov.l r3, @r1
    rts
    mov.l r4, @r5
