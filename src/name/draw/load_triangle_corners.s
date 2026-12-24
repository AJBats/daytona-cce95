/* load_triangle_corners: CCE's 06033BD4-06033BEB
 * Takes a triangle's three corners from the transformed points. */
    .global load_triangle_corners
load_triangle_corners:
    mov.w @r8+, r10
    mov.w @r8+, r11
    mov.w @r8+, r12
    add r1, r10
    mov.w @(128, gbr), r0
    add r1, r11
    add r1, r12
    tst #0x20, r0
    bf/s load_normal
    mov r12, r13
    rts
    nop
