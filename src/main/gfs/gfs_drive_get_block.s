/* gfs_drive_get_block: CCE's 0600D324-0600D341
 * Asks the drive's second routine for a block to copy from. */
    .global gfs_drive_get_block
gfs_drive_get_block:
    mov.l r14, @-r15
    add #-0x4, r15
    mov.l .L_drive_get_block_routines_0600D388, r1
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
