/* gfs_close: CCE's 0600A62C-0600A649
 * Closes the file r4. */
    .global gfs_close
gfs_close:
    mov.l r14, @-r15
    mov r4, r14
    sts.l pr, @-r15
    tst r14, r14
    bt .L_0600A642
    mov #0x1, r5
    bsr gfs_stop_drive
    mov r14, r4
    mov.l .L_gfs_release_0600A840, r2
    jsr @r2
    mov r14, r4
.L_0600A642:
    mov #0x0, r4
    lds.l @r15+, pr
    bra gfs_set_error
    mov.l @r15+, r14
