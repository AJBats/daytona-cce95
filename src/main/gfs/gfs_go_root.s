/* gfs_go_root: CCE's 0600CBB6-0600CBB9
 * Sends the CD block to the first folder. */
    .global gfs_go_root
gfs_go_root:
    bra gfs_go_folder
    mov #-0x1, r4
