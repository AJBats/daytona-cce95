/* unused_gfs_set_error_routine: CCE's 0600B094-0600B0A5
 * Sets the routine that is called on an error. */
    .global unused_gfs_set_error_routine
unused_gfs_set_error_routine:
    mov.l .L_gfs_memory_0600B0F8, r6
    mov.l @r6, r3
    mov.w .L_wpool_0600B0DC, r0
    mov.l r4, @(r0, r3)
    mov.l @r6, r3
    add #0x4, r0
    mov.l r5, @(r0, r3)
    bra gfs_set_error
    mov #0x0, r4
