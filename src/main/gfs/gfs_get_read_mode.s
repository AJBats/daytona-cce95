/* gfs_get_read_mode: CCE's 0600B932-0600B939
 * r0 = how the CD block reads the file r4. */
    .global gfs_get_read_mode
gfs_get_read_mode:
    add #0xC, r4
    mov #0x4C, r0
    rts
    mov.l @(r0, r4), r0
