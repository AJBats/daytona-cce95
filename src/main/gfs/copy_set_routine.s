/* copy_set_routine: CCE's 0600DC24-0600DC37
 * Sets a routine that takes the data. */
    .global copy_set_routine
copy_set_routine:
    add #0x6C, r4
    mov #0x4, r3
    mov.l r6, @(36, r4)
    mov.l r5, @(40, r4)
    rts
    mov.l r3, @(56, r4)
.L_wpool_0600DC30:
    .2byte 0x044C
    .2byte 0xFFFF
    .balign 4
.L_gfs_memory_0600DC34:
    .4byte gfs_memory
