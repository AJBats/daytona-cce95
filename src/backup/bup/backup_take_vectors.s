/* backup_take_vectors: CCE's 0603EC2A-0603EC41
 * Puts an empty routine in the BIOS pointers 06000340 and 06000344 and keeps the old ones. */
    .global backup_take_vectors
backup_take_vectors:
    mov.l .L_pool_0603EC6C, r5
    mov.l .L_pool_0603EC70, r2
    mov.l @r5, r3
    mov.l .L_backup_empty_routine_0603EC74, r4
    mov.l r3, @r2
    mov.l r4, @r5
    add #0x4, r5
    mov.l .L_pool_0603EC78, r1
    mov.l @r5, r3
    mov.l r3, @r1
    rts
    mov.l r4, @r5
