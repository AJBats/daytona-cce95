/* gfs_return_0: CCE's 0600B1A4-0600B1A7
 * Returns 0. gfs_close_all gives it to the files as their copy routine. */
    .global gfs_return_0
gfs_return_0:
    rts
    mov #0x0, r0
