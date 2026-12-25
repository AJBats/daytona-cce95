/* unused_cd_get_mask: CCE's 0600A04E-0600A055
 * r0 = the CD block's interrupt mask. */
    .global unused_cd_get_mask
unused_cd_get_mask:
    mov.l .L_pool_0600A138, r2
    mov.w @r2, r0
    rts
    extu.w r0, r0
