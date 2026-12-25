/* unused_write_mode_fade: CCE's 0602CFEA-0602CFFD
 * Writes NBG3's blend ratio now. */
    .global unused_write_mode_fade
unused_write_mode_fade:
    mov.l .L_mode_blend_high_0602D088, r2
    mov.l .L_mode_blend_0602D084, r0
    mov.w @r2, r3
    mov.w @r0, r1
    extu.w r3, r3
    shll8 r3
    or r1, r3
    mov.l .L_pool_0602D08C, r1
    rts
    mov.w r3, @r1
