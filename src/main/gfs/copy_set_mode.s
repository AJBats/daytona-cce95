/* copy_set_mode: CCE's 0600D3CA-0600D3D5
 * Sets how it copies; r0 = the mode before. */
    .global copy_set_mode
copy_set_mode:
    mov.l @(56, r4), r0
    mov.l r5, @(56, r4)
    mov #0x0, r5
    mov.l r5, @(36, r4)
    rts
    mov.l r5, @(40, r4)
