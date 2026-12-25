/* unused_gfs_next_disc_number: CCE's 0600B0BE-0600B107
 * Adds the byte 06000CCD to r4 when the byte 06000CCC is 1. What for isn't clear. */
    .global unused_gfs_next_disc_number
unused_gfs_next_disc_number:
    mov.l .L_pool_0600B100, r1
    mov.b @r1, r0
    extu.b r0, r0
    cmp/eq #0x1, r0
    movt r0
    cmp/eq #0x1, r0
    bf .L_0600B0D4
    mov.l .L_pool_0600B104, r3
    mov.b @r3, r2
    extu.b r2, r2
    add r2, r4
.L_0600B0D4:
    rts
    mov r4, r0
.L_wpool_0600B0D8:
    .2byte 0x0800
.L_wpool_0600B0DA:
    .2byte 0x00A8
.L_wpool_0600B0DC:
    .2byte 0x00B8
    .2byte 0xFFFF
    .balign 4
.L_pool_0600B0E0:
    .4byte 0x000FFFFF
.L_copy_set_buffer_0600B0E4:
    .4byte copy_set_buffer
.L_copy_set_mode_0600B0E8:
    .4byte copy_set_mode
.L_copy_set_routine_0600B0EC:
    .4byte copy_set_routine
.L_drive_start_copy_0600B0F0:
    .4byte drive_start_copy
.L_unused_drive_move_pickup_0600B0F4:
    .4byte unused_drive_move_pickup
.L_gfs_memory_0600B0F8:
    .4byte gfs_memory
.L_copy_struct_0600B0FC:
    .4byte copy_struct
.L_pool_0600B100:
    .4byte KERNEL_DISC_IS
.L_pool_0600B104:
    .4byte KERNEL_DISC_IS_1
