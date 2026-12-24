/* drive_tell: CCE's 0600E09A-0600E0A5
 * r0 = the file's place, in sectors. */
    .global drive_tell
drive_tell:
    add #-0x4, r15
    mov.l .L_drive_get_place_0600E150, r3
    mov.l r4, @r15
    add #0x1C, r4
    jmp @r3
    add #0x4, r15
