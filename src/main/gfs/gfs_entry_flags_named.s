/* gfs_entry_flags_named: CCE's 0600CBA2-0600CBB5
 * r0 = the entry's flags, list with names. */
    .global gfs_entry_flags_named
gfs_entry_flags_named:
    mov r4, r0
    mov r4, r3
    shll r0
    add r3, r0
    shll2 r0
    shll r0
    add r5, r0
    mov.b @(11, r0), r0
    rts
    extu.b r0, r0
