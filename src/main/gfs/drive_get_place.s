/* drive_get_place: CCE's 0600E68C-0600E693
 * r0 = the file's place, in sectors. */
    .global drive_get_place
drive_get_place:
    mov.l @(36, r4), r3
    mov.l @(32, r4), r0
    rts
    add r3, r0
