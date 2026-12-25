/* gfs_drive_start_copy: CCE's 0600D342-0600D35D
 * Calls the drive's third routine: starts giving the data. */
    .global gfs_drive_start_copy
gfs_drive_start_copy:
    add #-0x8, r15
    mov.l .L_drive_start_copy_routines_0600D38C, r1
    mov r5, r3
    mov.l r5, @r15
    mov.l @(28, r3), r2
    mov.l r2, @(4, r15)
    mov r2, r0
    mov.l @r15, r5
    shll2 r0
    shll2 r0
    add #0x1C, r5
    mov.l @(r0, r1), r0
    jmp @r0
    add #0x8, r15
