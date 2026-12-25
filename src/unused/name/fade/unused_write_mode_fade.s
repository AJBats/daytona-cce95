/* unused_write_mode_fade: CCE's 0602E1EE-0602E201
 * Writes NBG3's blend ratio now. */
    .global unused_write_mode_fade
unused_write_mode_fade:
    mov.l .L_mode_blend_high_0602E28C, r2
    mov.l .L_mode_blend_0602E288, r0
    mov.w @r2, r3
    mov.w @r0, r1
    extu.w r3, r3
    shll8 r3
    or r1, r3
    mov.l .L_pool_0602E290, r1
    rts
    mov.w r3, @r1
