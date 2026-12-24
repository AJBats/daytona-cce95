/* drive_seek: CCE's 0600E0A6-0600E0AB
 * Moves the file's place. */
    .global drive_seek
drive_seek:
    mov.l .L_drive_set_place_0600E154, r3
    jmp @r3
    mov #0x0, r6
