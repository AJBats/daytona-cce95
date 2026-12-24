/* gfs_store_entry: CCE's 0600D2CE-0600D2EB
 * Writes the record r5 as an entry of the list r4. */
    .global gfs_store_entry
gfs_store_entry:
    mov #0x19, r0
    mov.l @r5, r3
    mov.l r3, @r4
    mov.l @(4, r5), r2
    mov.l r2, @(4, r4)
    mov.b @(r0, r5), r0
    mov.b r0, @(10, r4)
    mov.b @(9, r5), r0
    mov.b r0, @(11, r4)
    mov.b @(10, r5), r0
    mov.b r0, @(8, r4)
    mov.b @(11, r5), r0
    rts
    mov.b r0, @(9, r4)
    .2byte 0x0000
