/* unused_copy_get_done: CCE's 0600D420-0600D423
 * r0 = how many it has copied. */
    .global unused_copy_get_done
unused_copy_get_done:
    rts
    mov.l @(28, r4), r0
