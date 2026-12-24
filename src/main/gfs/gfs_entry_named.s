/* gfs_entry_named: CCE's 0600CB80-0600CB8F
 * r0 = the address of entry r4 in a list with names (24 bytes each). */
    .global gfs_entry_named
gfs_entry_named:
    mov r4, r0
    mov r4, r3
    shll r0
    add r3, r0
    shll2 r0
    shll r0
    rts
    add r5, r0
