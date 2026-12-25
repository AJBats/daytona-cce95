/* unused_return_1: CCE's 0600D37C-0600D393
 * Returns 1. */
    .global unused_return_1
unused_return_1:
    rts
    mov #0x1, r0
    .balign 4
.L_drive_sectors_in_routines_0600D380:
    .4byte drive_sectors_in_routines
.L_pool_0600D384:
    .4byte 0x0000FFFF
.L_drive_get_block_routines_0600D388:
    .4byte drive_get_block_routines
.L_drive_start_copy_routines_0600D38C:
    .4byte drive_start_copy_routines
.L_drive_end_copy_routines_0600D390:
    .4byte drive_end_copy_routines
