/* copy_set_unit: CCE's 0600D3D6-0600D3D9
 * Sets its sector size. */
    .global copy_set_unit
copy_set_unit:
    rts
    mov.l r5, @(44, r4)
