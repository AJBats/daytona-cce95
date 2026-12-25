/* unused_transform_points_clipped: CCE's 060392C0-060393A1
 * draw_model_clipped's transform. Each point also gets marks for the clipping: 1 near the camera
 * and far to its side, 2 nearer than the near plane, 4 off the screen. */
    .global unused_transform_points_clipped
unused_transform_points_clipped:
    mov.l r14, @-r15
    mov.l @(4, r1), r13
    add r1, r13
    mov.w @(0, r1), r0
    mov r0, r11
    mov.l @(28, r14), r10
    mov.l @(0, r14), r9
    mov.w @(140, gbr), r0
    mov r0, r7
    add #-0x8, r15
    mov r15, r5
    mov.w .L_wpool_060393D0, r6
    mov.l .L_pool_060393D4, r4
    add r14, r4
.L_060392DC:
    mov.w @r13+, r12
    mov.w @r13+, r1
    mov.w @r13+, r2
    mov.l r1, @(0, r5)
    mov.l r2, @(4, r5)
    mov.l @r4+, r0
    dmuls.l r0, r12
    mov.l r7, @(16, r6)
    mov #0x0, r1
    mac.l @r4+, @r5+
    mac.l @r4+, @r5+
    add #-0x8, r5
    mov.l @r4+, r8
    sts mach, r0
    sts macl, r3
    add #-0x30, r4
    xtrct r0, r3
    add r8, r3
    mov.l @r4+, r2
    dmuls.l r2, r12
    mov.l r3, @(0, r6)
    mov.l r1, @(20, r6)
    mac.l @r4+, @r5+
    and r6, r3
    mov.l r3, @(4, r10)
    mac.l @r4+, @r5+
    add #-0x8, r5
    mov.l @r4+, r8
    sts mach, r0
    sts macl, r1
    mov.l @r4+, r2
    dmuls.l r2, r12
    xtrct r0, r1
    add r8, r1
    mac.l @r4+, @r5+
    mov.l r1, @(8, r10)
    mac.l @r4+, @r5+
    add #-0x8, r5
    mov.l @r4+, r8
    sts mach, r0
    sts macl, r2
    xtrct r0, r2
    add r8, r2
    mov.l r2, @(12, r10)
    mov #0x8, r0
    shll16 r0
    cmp/gt r0, r3
    bt .L_06039350
    mov.l @(8, r14), r0
    cmp/gt r0, r1
    bt .L_0603938E
    cmp/gt r0, r2
    bt .L_0603938E
    neg r0, r0
    cmp/gt r1, r0
    bt .L_0603938E
    cmp/gt r2, r0
    bt .L_0603938E
.L_06039350:
    cmp/gt r3, r9
    bt .L_06039394
    mov.l @(28, r6), r3
    dmuls.l r3, r1
    neg r2, r2
    sts mach, r0
    dmuls.l r3, r2
    mov r0, r1
    shll16 r0
    sts mach, r2
    extu.w r2, r8
    or r8, r0
    mov.l r0, @(0, r10)
    mov.w @(24, gbr), r0
    cmp/gt r0, r1
    bt .L_0603939A
    neg r0, r0
    cmp/gt r1, r0
    bt .L_0603939A
    mov.w @(26, gbr), r0
    cmp/gt r0, r2
    bt .L_0603939A
    neg r0, r0
    cmp/gt r2, r0
    bt .L_0603939A
.L_06039382:
    dt r11
    bf/s .L_060392DC
    add #0x10, r10
    add #0x8, r15
    rts
    mov.l @r15+, r14
.L_0603938E:
    add #0x1, r3
    bra .L_06039382
    mov.l r3, @(4, r10)
.L_06039394:
    add #0x2, r3
    bra .L_06039382
    mov.l r3, @(4, r10)
.L_0603939A:
    mov.l @(4, r10), r3
    add #0x4, r3
    bra .L_06039382
    mov.l r3, @(4, r10)
