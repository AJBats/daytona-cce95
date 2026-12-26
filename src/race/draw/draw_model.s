/* draw_model: CCE's 060457DC-06045831
 * Draws the model at r5 with the matrix at r4: transforms its points, lights it, then makes a
 * VDP1 command of each polygon that faces the camera, while there is room.
 *
 * The polygon loop is ours. It does the quads with a texture and no light from end to end by itself, as
 * draw_model_clipped's does: nearly all of a car's. The rest goes to CCE's model_quad and model_triangle. */
    .global draw_model
draw_model:
    stc.l gbr, @-r15
    sts.l pr, @-r15
    bsr draw_model_begin
    mov.l r14, @-r15
    .global FUN_060457E4
FUN_060457E4:
    mov.l @(136, gbr), r0
    extu.w r0, r1
    shlr16 r0
    cmp/hs r1, r0
    bt .L_06045820
    bsr model_transform
    mov r5, r1
    bsr light_points
    mov.l @(48, r14), r1
    mov.l @(48, r14), r1
    mov.l @(8, r1), r8
    add r1, r8
    mov.w @(2, r1), r0
    mov.l r0, @-r15         /* how many polygons are left */
model_loop:
    mov.l @(136, gbr), r0
    extu.w r0, r1
    shlr16 r0
    cmp/hs r1, r0
    bt model_end
    mov.w @r8+, r0
    mov.w r0, @(128, gbr)
    mov r0, r2
    mov.w @r8+, r0
    mov.w r0, @(130, gbr)
    mov r2, r0
    tst #0x1, r0
    bf model_triangles
    tst #0x40, r0
    bt model_other_quad
    tst #0xA0, r0
    bf model_other_quad
    mov.l @(28, r14), r1
    mov.w @r8+, r10
    mov.w @r8+, r11
    add r1, r10
    mov.w @r8+, r12
    add r1, r11
    mov.w @r8+, r13
    add r1, r12
    add r1, r13
    mov.l @(4, r10), r4
    mov.l @(4, r11), r5
    mov.l @(4, r12), r6
    mov r4, r0
    mov.l @(4, r13), r7
    or r5, r0
    or r6, r0
    or r7, r0
    tst #0x2, r0
    bf model_next           /* a corner is marked: too near */
    facing_test_inline model_next, model_facing
    mov.l @(4, r11), r5
    mov.l @(4, r12), r6
    quad_depth_inline
    mov.w @(136, gbr), r0
    mov.l .L_pool_model_commands, r7
    shll2 r0
    shll r0
    add r0, r7
    mov.w @(128, gbr), r0
    fill_texture_inline .L_wpool_model_distorted
    mov.l r2, @(4, r7)
    mov.l @r10, r0
    mov.l @r11, r1
    mov.l @r12, r2
    mov.l @r13, r3
    mov.l r0, @(12, r7)
    mov.w @(128, gbr), r0
    mov.l r1, @(16, r7)
    mov.w .L_wpool_model_strips, r1
    mov.l r2, @(20, r7)
    tst r1, r0
    bf/s model_strips
    mov.l r3, @(24, r7)
    mov.w @(136, gbr), r0
    bucket_add_inline
    add #0x4, r0
    mov.w r0, @(136, gbr)
model_next:
    mov.l @r15, r0
    dt r0
    bt/s model_end
    mov.l r0, @r15
    bra model_loop
    nop
model_end:
    add #0x4, r15
.L_06045820:
    mov.l @(44, r14), r4
    mov.l @r15+, r14
    lds.l @r15+, pr
    rts
    ldc.l @r15+, gbr
model_other_quad:
    bsr model_quad
    nop
    bra model_next
    nop
model_triangles:
    bsr model_triangle
    nop
    bra model_next
    nop
model_strips:               /* a polygon the block outside the race program looks at */
    mov #0x4, r0
    mov.b r0, @(155, gbr)
    bsr model_tail
    mov r4, r0
    bra model_next
    nop
model_tail:
    sts.l pr, @-r15
    bra vdp1x_face_tail
    mov.l r0, @(156, gbr)
.L_wpool_model_distorted:
    .2byte 0x1002
.L_wpool_model_strips:
    .2byte 0xC000
    .balign 4
.L_pool_model_commands:
    .4byte COMMANDS
