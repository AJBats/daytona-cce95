/* transform_points_clipped: CCE's 06046520-06046601, the loop put in a quicker order
 * draw_model_clipped's transform. Each point also gets marks for the clipping: 1 near the camera and far to its side, 2
 * nearer than the near plane, 4 off the screen, by bounds_on_screen's rule for one point: a quad without a mark is
 * wholly on the screen.
 *
 * The camera's z (r3) is known first, and the divider works on 1 / z while x and y are made. Only points nearer than 8
 * units can be near the camera or before the near plane (its distance is 0.5 or 1.25). */
    .global transform_points_clipped
transform_points_clipped:
    mov.l r14, @-r15
    mov.l @(4, r1), r13
    add r1, r13
    mov.w @r1, r0
    mov r0, r11
    mov.l @(28, r14), r10
    mov.w @(140, gbr), r0
    mov r0, r7
    add #-0x8, r15
    mov r15, r5
    mov.w .L_wpool_06046630, r6
    mov.l .L_pool_06046634, r4
    add r14, r4
    mov #0x8, r14
    shll16 r14              /* r14 = 8 units */
transform_clipped_loop:
    mov.w @r13+, r12
    mov.w @r13+, r1
    mov.w @r13+, r2
    mov.l @r4+, r0
    mov.l r1, @(0, r5)
    dmuls.l r0, r12
    mov.l r2, @(4, r5)
    mov #0x0, r1
    mov.l r7, @(16, r6)
    mac.l @r4+, @r5+
    mac.l @r4+, @r5+
    add #-0x8, r5
    mov.l @r4+, r8
    sts mach, r0
    sts macl, r3
    add #-0x30, r4
    xtrct r0, r3
    mov.l @r4+, r2
    add r8, r3
    dmuls.l r2, r12
    mov.l r3, @(0, r6)
    mov.l r1, @(20, r6)     /* starts the division */
    mac.l @r4+, @r5+
    and r6, r3
    mac.l @r4+, @r5+
    add #-0x8, r5
    mov.l @r4+, r8
    sts mach, r0
    sts macl, r1
    mov.l @r4+, r2
    xtrct r0, r1
    dmuls.l r2, r12
    add r8, r1
    mac.l @r4+, @r5+
    mov.l r1, @(8, r10)
    mac.l @r4+, @r5+
    add #-0x8, r5
    mov.l @r4+, r8
    sts mach, r0
    sts macl, r2
    cmp/gt r14, r3
    xtrct r0, r2
    add r8, r2
    bf/s transform_clipped_close
    mov.l r2, @(12, r10)
transform_clipped_project:
    mov.l @(28, r6), r8     /* k / z */
    dmuls.l r8, r1
    neg r2, r2
    sts mach, r1
    dmuls.l r8, r2
    mov.w @(24, gbr), r0    /* half the screen's width */
    sts mach, r2
    mov r2, r8
    shll16 r8
    xtrct r1, r8
    exts.w r1, r1
    mov.l r8, @(0, r10)
    add r0, r1
    shll r0
    cmp/hs r0, r1           /* x < -w or x >= w */
    bt/s transform_clipped_off
    mov.w @(26, gbr), r0    /* and height */
    exts.w r2, r2
    add r0, r2
    shll r0
    cmp/hs r0, r2
    bt transform_clipped_off
transform_clipped_next:
    mov.l r3, @(4, r10)
    dt r11
    bf/s transform_clipped_loop
    add #0x10, r10
    add #0x8, r15
    rts
    mov.l @r15+, r14
transform_clipped_off:
    bra transform_clipped_next
    add #0x4, r3
transform_clipped_close:
    mov.l @(8, gbr), r0
    cmp/gt r0, r1
    bt transform_clipped_aside
    cmp/gt r0, r2
    bt transform_clipped_aside
    neg r0, r0
    cmp/gt r1, r0
    bt transform_clipped_aside
    cmp/gt r2, r0
    bt transform_clipped_aside
    mov.l @(0, gbr), r0
    cmp/gt r3, r0
    bf transform_clipped_project
    bra transform_clipped_next
    add #0x2, r3
transform_clipped_aside:
    bra transform_clipped_next
    add #0x1, r3
