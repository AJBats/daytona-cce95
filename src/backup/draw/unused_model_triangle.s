/* unused_model_triangle: CCE's 0602DDDE-0602DE1F
 * model_quad for a polygon of three corners. */
    .global unused_model_triangle
unused_model_triangle:
    sts.l pr, @-r15
    bsr unused_load_triangle_corners
    mov.l @(28, r14), r1
    mov.l @(4, r10), r0
    mov.l @(4, r11), r1
    or r1, r0
    mov.l @(4, r12), r1
    or r1, r0
    tst #0x2, r0
    bf .L_0602DE1A
    mov.w @(128, gbr), r0
    tst #0x10, r0
    bt .L_0602DDFC
    bsr unused_facing_test
    mov r15, r7
.L_0602DDFC:
    bsr unused_fill_command
    mov.w @(136, gbr), r0
    bsr unused_store_corners
    mov.b @(128, gbr), r0
    bsr unused_triangle_depth
    mov.w @(128, gbr), r0
    mov #0x4, r0
    mov.b r0, @(155, gbr)
    bsr unused_bucket_add
    mov.w @(136, gbr), r0
    mov.w @(136, gbr), r0
    lds.l @r15+, pr
    add #0x4, r0
    rts
    mov.w r0, @(136, gbr)
.L_0602DE1A:
    lds.l @r15+, pr
    rts
    nop
