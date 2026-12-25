/* unused_cd_set_mask: CCE's 0600A056-0600A05B
 * Sets the CD block's interrupt mask. */
    .global unused_cd_set_mask
unused_cd_set_mask:
    mov.l .L_pool_0600A138, r3
    rts
    mov.w r4, @r3
