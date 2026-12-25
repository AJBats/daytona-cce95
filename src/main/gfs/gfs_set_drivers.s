/* gfs_set_drivers: CCE's 0600B1A8-0600B1E7
 * Fills the table of the CD's four routines. */
    .global gfs_set_drivers
gfs_set_drivers:
    mov.l .L_gfs_memory_0600B1D0, r3
    mov.l @r3, r4
    mov.l .L_drive_step_0600B1D8, r2
    add #0x4, r4
    mov.l .L_drive_stop_0600B1DC, r1
    mov.l r2, @r4
    mov.l r1, @(4, r4)
    mov.l .L_drive_seek_0600B1E0, r2
    mov.l .L_drive_tell_0600B1E4, r1
    mov.l r2, @(8, r4)
    rts
    mov.l r1, @(12, r4)
.L_wpool_0600B1C0:
    .2byte 0x0098
    .2byte 0xFFFF
    .balign 4
.L_pool_0600B1C4:
    .4byte KERNEL_DISC_IS
.L_cdr_reserve_last_part_0600B1C8:
    .4byte cdr_reserve_last_part
.L_gfs_go_root_0600B1CC:
    .4byte gfs_go_root
.L_gfs_memory_0600B1D0:
    .4byte gfs_memory
.L_pool_0600B1D4:
    .4byte KERNEL_DISC_IS_2
.L_drive_step_0600B1D8:
    .4byte drive_step
.L_drive_stop_0600B1DC:
    .4byte drive_stop
.L_drive_seek_0600B1E0:
    .4byte drive_seek
.L_drive_tell_0600B1E4:
    .4byte drive_tell
