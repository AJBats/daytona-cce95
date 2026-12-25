/* unused_copy_get_place: CCE's 0600DB96-0600DB99
 * r0 = how far into the file's address it is. */
    .global unused_copy_get_place
unused_copy_get_place:
    rts
    mov.l @(8, r4), r0
