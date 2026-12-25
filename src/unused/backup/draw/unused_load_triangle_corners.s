/* unused_load_triangle_corners: CCE's 0602DE3C-0602DE53
 * Takes a triangle's three corners from the transformed points. */
    .global unused_load_triangle_corners
unused_load_triangle_corners:
    mov.w @r8+, r10
    mov.w @r8+, r11
    mov.w @r8+, r12
    add r1, r10
    mov.w @(128, gbr), r0
    add r1, r11
    add r1, r12
    tst #0x20, r0
    bf/s unused_load_normal
    mov r12, r13
    rts
    nop
