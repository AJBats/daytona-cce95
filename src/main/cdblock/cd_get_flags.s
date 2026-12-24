/* cd_get_flags: CCE's 0600A012-0600A019
 * r0 = the CD block's HIRQ flags. */
    .global cd_get_flags
cd_get_flags:
    mov.l .L_pool_0600A130, r3
    mov.w @r3, r0
    rts
    extu.w r0, r0
