/* change_vdp1_frame: CCE's 060071AE-060071B5
 * Tells the VDP1 to show the frame it has drawn (FBCR = 3). */
    .global change_vdp1_frame
change_vdp1_frame:
    mov #0x3, r3
    mov.l .L_pool_0600723C, r2
    rts
    mov.w r3, @r2
