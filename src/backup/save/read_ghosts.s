/* read_ghosts: CCE's 060299FA-06029A67
 * Reads the ghost file from the cartridge to 00210F00 and counts the try. */
    .global read_ghosts
read_ghosts:
    sts.l pr, @-r15
    mov.l .L_pool_06029A58, r3
    mov.l .L_ghost_data_06029A5C, r2
    mov.l .L_ghost_name_06029A40, r5
    mov r3, r6
    mov.l r3, @r2
    mov.l .L_backup_read_06029A60, r3
    jsr @r3
    mov #0x1, r4
    mov.l .L_tries_06029A64, r5
    mov.b @r5, r2
    lds.l @r15+, pr
    add #0x1, r2
    rts
    mov.b r2, @r5
    .balign 4
.L_pool_06029A18:
    .4byte SHARED_SAVE_FLAGS
.L_records_text_06029A1C:
    .4byte records_text
.L_save_buffer_06029A20:
    .4byte save_buffer
.L_write_save_file_06029A24:
    .4byte write_save_file
.L_save_devices_06029A28:
    .4byte save_devices
.L_save_cartridge_06029A2C:
    .4byte save_cartridge
.L_pool_06029A30:
    .4byte SMPC_SF
.L_pool_06029A34:
    .4byte SMPC_COMREG
.L_save_names_06029A38:
    .4byte save_names
.L_unused_backup_delete_06029A3C:
    .4byte unused_backup_delete
.L_ghost_name_06029A40:
    .4byte ghost_name
.L_pool_06029A44:
    .4byte 0x0000F111
.L_backup_status_06029A48:
    .4byte backup_status
.L_save_place_06029A4C:
    .4byte save_place
.L_pool_06029A50:
    .4byte GHOST_SAVE
.L_pool_06029A54:
    .4byte SHARED_GHOST_TIMES
.L_pool_06029A58:
    .4byte STORED_GHOSTS
.L_ghost_data_06029A5C:
    .4byte ghost_data
.L_backup_read_06029A60:
    .4byte backup_read
.L_tries_06029A64:
    .4byte tries
