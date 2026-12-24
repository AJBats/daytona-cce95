/* copy_set_amount: CCE's 0600D424-0600D429
 * Sets how many sectors at once; r0 = the number before. */
    .global copy_set_amount
copy_set_amount:
    mov.l @(20, r4), r0
    rts
    mov.l r5, @(20, r4)
