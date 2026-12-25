/* unused_copy_get_sectors: CCE's 0600D41C-0600D41F
 * r0 = how many sectors it is to copy. */
    .global unused_copy_get_sectors
unused_copy_get_sectors:
    rts
    mov.l @(24, r4), r0
