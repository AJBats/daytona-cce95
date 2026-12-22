/* load_quad_corners: CCE's 06045AC0-06045B0F
 * r10 to r13 = a quad's four transformed points, from its indexes at r8; its normal too if it is
 * lit. */
    .global load_quad_corners
load_quad_corners:
    mov.w @r8+, r10
    mov.w @r8+, r11
    mov.w @r8+, r12
    add r1, r10
    mov.w @r8+, r13
    add r1, r11
    mov.w @(128, gbr), r0
    add r1, r12
    tst #0x20, r0
    bf/s .L_06045AF4
    add r1, r13
    rts
    nop
    nop
    /* load_triangle_corners (CCE's 06045ADC): r10 to r12 = a triangle's three transformed points
     * (r13 the third again); its normal too if it is lit. */
    .global load_triangle_corners
load_triangle_corners:
xref_06045ADC:
    mov.w @r8+, r10
    mov.w @r8+, r11
    mov.w @r8+, r12
    add r1, r10
    mov.w @(128, gbr), r0
    add r1, r11
    add r1, r12
    tst #0x20, r0
    bf/s .L_06045AF4
    mov r12, r13
    rts
    nop
    /* load_normal (CCE's 06045AF4): Copies a polygon's normal into the render context. */
    .global load_normal
load_normal:
.L_06045AF4:
xref_06045AF4:
    mov #0x40, r0
    add r14, r0
    mov.w @r8+, r1
    mov.w @r8+, r2
    shll2 r1
    mov.w @r8+, r3
    shll2 r2
    mov.l r1, @(0, r0)
    shll2 r3
    mov.l r2, @(4, r0)
    rts
    mov.l r3, @(8, r0)
.L_wpool_06045B0C:
    .2byte 0x0200
.L_wpool_06045B0E:
    .2byte 0x0009
