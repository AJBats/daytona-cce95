/* unused_quad_near_bits: CCE's 06033C08-06033C3F
 * T = a corner is near the camera and far to its side, so the quad is dropped; else r0 = which
 * corners are nearer than the near plane, polygon_quad's table index. */
    .global unused_quad_near_bits
unused_quad_near_bits:
    mov.b @(7, r13), r0
    mov #0x1, r2
    tst r2, r0
    bf .L_06033C3A
    mov #0x2, r1
    and r0, r1
    mov.b @(7, r12), r0
    shll r1
    tst r2, r0
    bf .L_06033C3A
    and #0x2, r0
    or r0, r1
    mov.b @(7, r11), r0
    shll r1
    tst r2, r0
    bf .L_06033C3A
    and #0x2, r0
    or r0, r1
    mov.b @(7, r10), r0
    shll r1
    tst r2, r0
    bf .L_06033C3A
    and #0x2, r0
    rts
    or r1, r0
.L_06033C3A:
    rts
    nop
    nop
