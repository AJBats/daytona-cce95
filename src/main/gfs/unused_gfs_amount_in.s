/* unused_gfs_amount_in: CCE's 0600A8A4-0600A8B1
 * r0 = how much of the file r4 is in, asked of the drive. Not known by its error number. */
    .global unused_gfs_amount_in
unused_gfs_amount_in:
    tst r4, r4
    bf .L_0600A8AC
    bra gfs_set_error
    mov #-0xB, r4
.L_0600A8AC:
    mov.l .L_gfs_drive_amount_in_0600A950, r2
    jmp @r2
    nop
    .balign 4
.L_gfs_drive_amount_in_0600A950:
    .4byte gfs_drive_amount_in
.L_gfs_get_fields_0600A94C:
    .4byte gfs_get_fields
