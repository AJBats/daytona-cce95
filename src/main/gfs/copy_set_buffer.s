/* copy_set_buffer: CCE's 0600DC18-0600DC23
 * Sets where the file goes, how big the place is and the sector size. */
    .global copy_set_buffer
copy_set_buffer:
    mov.l r5, @r4
    mov #0x0, r3
    mov.l r6, @(4, r4)
    mov.l r7, @(44, r4)
    rts
    mov.l r3, @(8, r4)
