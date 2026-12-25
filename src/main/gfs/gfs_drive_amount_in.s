/* gfs_drive_amount_in: CCE's 0600D30A-0600D323
 * Asks the drive's first routine how much of the file is in. */
    .global gfs_drive_amount_in
gfs_drive_amount_in:
    add #-0x4, r15
    mov.l .L_drive_sectors_in_routines_0600D380, r1
    mov #0x0, r6
    mov.l .L_pool_0600D384, r5
    add #0xC, r4
    mov.l @(28, r4), r3
    mov.l r3, @r15
    mov r3, r0
    shll2 r0
    shll2 r0
    mov.l @(r0, r1), r0
    jmp @r0
    add #0x4, r15
