/* cd_reset_flags: CCE's 0600A032-0600A043
 * Writes 0BE1h to HIRQ and cd_flags_seen. */
    .global cd_reset_flags
cd_reset_flags:
    sts.l pr, @-r15
    mov.w .L_wpool_0600A128, r4
    bsr cd_write_flags
    nop
    mov.w .L_wpool_0600A128, r2
    mov.l .L_cd_flags_seen_0600A134, r3
    lds.l @r15+, pr
    rts
    mov.w r2, @r3
