/* unused_copy_get_buffer: CCE's 0600DC0A-0600DC17
 * Reads what copy_set_buffer set. */
    .global unused_copy_get_buffer
unused_copy_get_buffer:
    mov.l @r4, r3
    mov.l r3, @r5
    mov.l @(4, r4), r2
    mov.l r2, @r6
    mov.l @(44, r4), r3
    rts
    mov.l r3, @r7
