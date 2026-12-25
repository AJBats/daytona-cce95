/* unused_gfs_drive_ready: CCE's 0600D2EC-0600D309
 * Calls the drive's first routine for the file. */
    .global unused_gfs_drive_ready
unused_gfs_drive_ready:
    mov.l r14, @-r15
    add #-0x4, r15
    mov.l .L_drive_sectors_in_routines_0600D380, r1
    mov r4, r14
    add #0xC, r14
    mov r14, r4
    mov.l @(28, r14), r3
    mov.l r3, @r15
    mov r3, r0
    shll2 r0
    shll2 r0
    mov.l @(r0, r1), r0
    add #0x4, r15
    jmp @r0
    mov.l @r15+, r14
