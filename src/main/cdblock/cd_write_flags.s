/* cd_write_flags: CCE's 0600A02C-0600A031
 * Writes r4 to HIRQ: a 0 clears. */
    .global cd_write_flags
cd_write_flags:
    mov.l .L_pool_0600A130, r3
    rts
    mov.w r4, @r3
