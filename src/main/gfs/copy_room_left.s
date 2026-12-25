/* copy_room_left: CCE's 0600DB9A-0600DBCB
 * r0 = how many bytes of room are left at the file's address. */
    .global copy_room_left
copy_room_left:
    mov.l @(44, r4), r3
    mov.l @(4, r4), r2
    mul.l r3, r2
    mov.l @(8, r4), r1
    sts macl, r0
    rts
    sub r1, r0
    .balign 4
.L_pool_0600DBA8:
    .4byte 0x0FFFFFFF
.L_pool_0600DBAC:
    .4byte 0x00200000
.L_pool_0600DBB0:
    .4byte 0x00300000
.L_pool_0600DBB4:
    .4byte 0x02000000
.L_pool_0600DBB8:
    .4byte 0x05900000
.L_copy_can_start_routines_0600DBBC:
    .4byte copy_can_start_routines
.L_gfs_drive_start_copy_0600DBC0:
    .4byte gfs_drive_start_copy
.L_copy_start_routines_0600DBC4:
    .4byte copy_start_routines
.L_copy_is_busy_routines_0600DBC8:
    .4byte copy_is_busy_routines
