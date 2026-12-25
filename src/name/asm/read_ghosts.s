/* read_ghosts: CCE's 0602B1E6-0602B253
 * The same code as the backup program's read_ghosts.
 * Nothing in the program leads here. */
    .global read_ghosts
read_ghosts:
    sts.l pr, @-r15
    mov.l .L_pool_0602B244, r3
    mov.l .L_ghost_data_0602B248, r2
    mov.l .L_ghost_name_0602B22C, r5
    mov r3, r6
    mov.l r3, @r2
    mov.l .L_backup_read_0602B24C, r3
    jsr @r3
    mov #0x1, r4
    mov.l .L_tries_0602B250, r5
    mov.b @r5, r2
    lds.l @r15+, pr
    add #0x1, r2
    rts
    mov.b r2, @r5
    .balign 4
.L_pool_0602B204:
    .4byte SHARED_SAVE_FLAGS
.L_records_text_0602B208:
    .4byte records_text
.L_save_buffer_0602B20C:
    .4byte save_buffer
.L_write_save_file_0602B210:
    .4byte write_save_file
.L_save_devices_0602B214:
    .4byte save_devices
.L_save_cartridge_0602B218:
    .4byte save_cartridge
.L_pool_0602B21C:
    .4byte SMPC_SF
.L_pool_0602B220:
    .4byte SMPC_COMREG
.L_save_names_0602B224:
    .4byte save_names
.L_backup_delete_0602B228:
    .4byte backup_delete
.L_ghost_name_0602B22C:
    .4byte ghost_name
.L_pool_0602B230:
    .4byte 0x0000F111
.L_backup_status_0602B234:
    .4byte backup_status
.L_save_place_0602B238:
    .4byte save_place
.L_pool_0602B23C:
    .4byte GHOST_SAVE
.L_pool_0602B240:
    .4byte SHARED_GHOST_TIMES
.L_pool_0602B244:
    .4byte STORED_GHOSTS
.L_ghost_data_0602B248:
    .4byte ghost_data
.L_backup_read_0602B24C:
    .4byte backup_read
.L_tries_0602B250:
    .4byte tries
