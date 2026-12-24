/* copy_make_room: CCE's 0600DBCC-0600DBF3
 * Fills the record of the room at the file's address. */
    .global copy_make_room
copy_make_room:
    mov.l .L_gfs_memory_0600DC34, r3
    mov.l @r3, r6
    mov.w .L_wpool_0600DC30, r2
    add r2, r6
    mov.l @(16, r6), r0
    tst r0, r0
    bt .L_0600DBDE
    rts
    mov #0x0, r0
.L_0600DBDE:
    mov r6, r0
    mov.l @(8, r4), r3
    mov.l @r4, r2
    add r3, r2
    mov #0x1, r4
    mov.l r2, @r6
    mov.l r4, @(4, r6)
    mov.l r5, @(8, r6)
    mov.l r4, @(16, r6)
    rts
    nop
