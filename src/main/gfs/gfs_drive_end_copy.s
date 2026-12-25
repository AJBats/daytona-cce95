/* gfs_drive_end_copy: CCE's 0600D35E-0600D37B
 * Calls the drive's fourth routine: the block is done with. */
    .global gfs_drive_end_copy
gfs_drive_end_copy:
    mov.l r14, @-r15
    mov.l .L_drive_end_copy_routines_0600D390, r0
    add #-0x4, r15
    mov r4, r14
    add #0xC, r14
    mov.l @(28, r14), r3
    mov r14, r4
    mov.l r3, @r15
    mov r3, r2
    shll2 r2
    shll2 r2
    mov.l @(r0, r2), r3
    add #0x4, r15
    jmp @r3
    mov.l @r15+, r14
