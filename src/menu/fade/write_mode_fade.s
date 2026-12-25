/* write_mode_fade: CCE's 06034CCA-06034CDD
 * Writes NBG3's blend ratio now. */
    .global write_mode_fade
write_mode_fade:
    mov.l .L_mode_blend_high_06034D68, r2
    mov.l .L_mode_blend_06034D64, r0
    mov.w @r2, r3
    mov.w @r0, r1
    extu.w r3, r3
    shll8 r3
    or r1, r3
    mov.l .L_pool_06034D6C, r1
    rts
    mov.w r3, @r1
