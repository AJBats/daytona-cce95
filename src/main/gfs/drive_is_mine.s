/* drive_is_mine: CCE's 0600E9B2-0600E9BD
 * r0 = 1 if the file has the drive. */
    .global drive_is_mine
drive_is_mine:
    add #-0x4, r15
    mov.l .L_cdr_has_drive_0600E9E0, r3
    mov.l r4, @r15
    mov.l @(28, r4), r4
    jmp @r3
    add #0x4, r15
