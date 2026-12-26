/* draw_model_clipped: CCE's 06045958-060459C3, its polygon loop ours
 * Draws a model whose polygons can reach behind the camera or off the screen, as the course's do: clips each one.
 *
 * Nearly all of the course's polygons are quads of a plain kind, before the near plane, with a texture. The loop does
 * those from end to end by itself, with what CCE's quad_near_bits, facing_test, quad_depth, fill_command,
 * quad_to_screen and bucket_add do, each test and each load once. The rest goes to CCE's own routines: a quad with a
 * corner before the near plane, one with its own normal, one lit or without a texture, and the triangles. The commands
 * come out the same as CCE's, in the same places (tools/draw_check.py). */
    .global draw_model_clipped
draw_model_clipped:
    stc.l gbr, @-r15
    sts.l pr, @-r15
    bsr draw_model_begin
    mov.l r14, @-r15
    mov.l @(136, gbr), r0
    extu.w r0, r1
    shlr16 r0
    cmp/hs r1, r0
    bt model_clipped_full
    bsr transform_points_clipped
    mov r5, r1
    mov.l @(48, r14), r1
    mov.l @(8, r1), r8
    add r1, r8
    mov.w @(2, r1), r0
    mov.l r0, @-r15         /* how many polygons are left */
model_clipped_loop:
    mov.l @(136, gbr), r0
    extu.w r0, r1
    shlr16 r0
    cmp/hs r1, r0
    bt model_clipped_end
    mov.w @r8+, r0
    mov.w r0, @(128, gbr)
    tst #0x1, r0
    bf/s model_clipped_triangle
    mov r0, r2
    mov.w @r8+, r0
    mov.w r0, @(130, gbr)
    mov r2, r0
    mov.l @(28, r14), r1
    mov.w @r8+, r10
    mov.w @r8+, r11
    add r1, r10
    mov.w @r8+, r12
    add r1, r11
    mov.w @r8+, r13
    add r1, r12
    tst #0x20, r0
    bf/s model_clipped_normal
    add r1, r13
    mov.l @(4, r10), r4
    mov.l @(4, r11), r5
    mov.l @(4, r12), r6
    mov.l @(4, r13), r7
    mov r4, r9              /* r9 = the corners' marks (transform_points_clipped) */
    or r5, r9
    or r6, r9
    or r7, r9
    mov r9, r0
    tst #0x3, r0
    bf model_clipped_by_cce
    facing_test_inline model_clipped_next, model_clipped_facing
    mov.l @(4, r11), r5
    mov.l @(4, r12), r6
    quad_depth_inline
    mov.l @(4, r14), r0
    cmp/ge r0, r4
    bt model_clipped_next   /* past the far plane */
    mov.w @(136, gbr), r0
    mov.l .L_pool_model_clipped_commands, r7
    shll2 r0
    shll r0
    add r0, r7
    mov.w @(128, gbr), r0
    tst #0x40, r0
    bt model_clipped_plain_kind
    tst #0x80, r0
    bf model_clipped_plain_kind
    fill_texture_inline .L_wpool_model_clipped_distorted
    mov r9, r0
    tst #0x4, r0
    bf/s model_clipped_off_screen
    mov.l r2, @(4, r7)
    /* wholly on the screen: VDP1 needn't clip it */
    swap.w r2, r0
    mov.w .L_wpool_model_clipped_clip_bits, r1
    and r1, r0
    mov.w .L_wpool_model_clipped_no_clip, r1
    or r1, r0
    mov.w r0, @(4, r7)
    mov.l @r10, r0
    mov.l @r11, r1
    mov.l @r12, r2
    mov.l @r13, r3
    mov.l r0, @(12, r7)
    mov.w @(128, gbr), r0
    mov.l r1, @(16, r7)
    mov.w .L_wpool_model_clipped_strips, r1
    mov.l r2, @(20, r7)
    tst r1, r0
    bf/s model_clipped_strips
    mov.l r3, @(24, r7)
    mov.w @(136, gbr), r0
    bucket_add_inline
    add #0x4, r0
    mov.w r0, @(136, gbr)
model_clipped_next:
    mov.l @r15, r0
    dt r0
    bt/s model_clipped_end
    mov.l r0, @r15
    bra model_clipped_loop
    nop
model_clipped_end:
    add #0x4, r15
model_clipped_full:
    mov.l @(44, r14), r4
    mov.l @r15+, r14
    lds.l @r15+, pr
    rts
    ldc.l @r15+, gbr
model_clipped_plain_kind:   /* no texture, or one with the light of its corners */
    bsr fill_command
    mov.w @(136, gbr), r0
model_clipped_off_screen:   /* cut or dropped by quad_to_screen */
    bsr model_clipped_fit
    mov r4, r0
    bra model_clipped_next
    nop
model_clipped_fit:
    sts.l pr, @-r15
    mov.l r0, @(156, gbr)
    bsr quad_to_screen
    mov.w @(128, gbr), r0
    bra vdp1x_face_tail
    nop
model_clipped_strips:       /* the block outside the race program cuts these up */
    mov #0x4, r0
    mov.b r0, @(155, gbr)
    bsr model_clipped_tail
    mov r4, r0
    bra model_clipped_next
    nop
model_clipped_tail:
    sts.l pr, @-r15
    bra vdp1x_face_tail
    mov.l r0, @(156, gbr)
model_clipped_normal:
    bsr load_normal
    nop
model_clipped_by_cce:
    bsr quad_near_bits
    nop
    bf 1f
    bsr polygon_quad
    cmp/eq #0x0, r0
1:  bra model_clipped_next
    nop
model_clipped_triangle:
    mov.w @r8+, r0
    mov.w r0, @(130, gbr)
    bsr load_triangle_corners
    mov.l @(28, r14), r1
    bsr triangle_near_bits
    nop
    bf 1f
    bsr polygon_triangle
    cmp/eq #0x0, r0
1:  bra model_clipped_next
    nop
.L_wpool_model_clipped_distorted:
    .2byte 0x1002
.L_wpool_model_clipped_clip_bits:
    .2byte 0xF9FF
.L_wpool_model_clipped_no_clip:
    .2byte 0x0800
.L_wpool_model_clipped_strips:
    .2byte 0xC000
    .balign 4
.L_pool_model_clipped_commands:
    .4byte COMMANDS
