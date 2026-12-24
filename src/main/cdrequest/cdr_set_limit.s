/* cdr_set_limit: CCE's 0600F6A6-0600F6AD
 * Sets how many steps may pass before cdr_step gives up. */
    .global cdr_set_limit
cdr_set_limit:
    mov.l .L_cdr_memory_0600F830, r2
    mov.l @r2, r3
    rts
    mov.l r4, @(60, r3)
