/* unused_gfs_move_pickup: CCE's 0600B04A-0600B093
 * Sends the drive to the file r4's place. */
    .global unused_gfs_move_pickup
unused_gfs_move_pickup:
    mov.l r14, @-r15
    mov.l r13, @-r15
    mov r4, r14
    sts.l pr, @-r15
    tst r14, r14
    bf .L_0600B05A
    bra .L_0600B084
    mov #-0xB, r4
.L_0600B05A:
    mov r14, r13
    add #0xC, r13
    mov r13, r4
    add #0x1C, r4
    mov.l @r4, r0
    tst r0, r0
    bf .L_0600B082
    bsr gfs_tell
    mov r14, r4
    mov.l .L_unused_drive_move_pickup_0600B0F4, r2
    mov r0, r5
    jsr @r2
    mov r13, r4
    mov r0, r4
    tst r4, r4
    bf .L_0600B084
    mov.l .L_gfs_memory_0600B0F8, r3
    mov.w .L_wpool_0600B0DA, r0
    mov.l @r3, r2
    mov.l r14, @(r0, r2)
.L_0600B082:
    mov #0x0, r4
.L_0600B084:
    lds.l @r15+, pr
    mov.l @r15+, r13
    bra gfs_set_error
    mov.l @r15+, r14
FUN_0600B08C:
    lds.l @r15+, pr
    mov.l @r15+, r13
    rts
    mov.l @r15+, r14
