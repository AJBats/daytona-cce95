/* unused_load_quad_corners: CCE's 06038860-0603887B
 * r10 to r13 = a quad's four transformed points, from its indexes at r8; its normal too if it is
 * lit. */
    .global unused_load_quad_corners
unused_load_quad_corners:
    mov.w @r8+, r10
    mov.w @r8+, r11
    mov.w @r8+, r12
    add r1, r10
    mov.w @r8+, r13
    add r1, r11
    mov.w @(128, gbr), r0
    add r1, r12
    tst #0x20, r0
    bf/s unused_load_normal
    add r1, r13
    rts
    nop
    nop
