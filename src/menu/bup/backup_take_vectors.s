/* backup_take_vectors: CCE's 06057A36-06057A4D
 * Puts an empty routine in the BIOS pointers 06000340 and 06000344 and keeps the old ones. */
    .global backup_take_vectors
backup_take_vectors:
    mov.l .L_pool_06057A78, r5
    mov.l .L_backup_vector_1_06057A7C, r2
    mov.l @r5, r3
    mov.l .L_backup_empty_routine_06057A80, r4
    mov.l r3, @r2
    mov.l r4, @r5
    add #0x4, r5
    mov.l .L_backup_vector_2_06057A84, r1
    mov.l @r5, r3
    mov.l r3, @r1
    rts
    mov.l r4, @r5
