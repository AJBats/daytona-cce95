/* gfs_entry_short: CCE's 0600CB72-0600CB7F
 * r0 = the address of entry r4 in a list without names (12 bytes each). */
    .global gfs_entry_short
gfs_entry_short:
    mov r4, r0
    mov r4, r3
    shll r0
    add r3, r0
    shll2 r0
    rts
    add r5, r0
