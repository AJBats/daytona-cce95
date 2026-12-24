/* near_clip: ours, not in CCE
 * A model's points on screen, with DUSA's rule for those nearer than the near distance. */

    .balign 4
    /* == Ultimate: near_clip == */
near_clip_transform:
    mov.l @(4, r1), r13
    add r1, r13
    mov.w @(0, r1), r0
    mov r0, r11
    mov.l @(28, r14), r10
    mov.l @(0, r14), r9  /* the near distance */
    mov.l .L_pool_near_clip_shadow_at, r0
    mov.l @r0, r0
    cmp/eq r1, r0
    bf near_clip_rule_set
    mov.l .L_pool_near_clip_k_all, r9  /* the shadow: every vertex by DUSA's rule */
near_clip_rule_set:
    mov.w @(140, gbr), r0
    mov r0, r7
    add #-8, r15
    mov r15, r5
    mov.w .L_wpool_near_clip_k_ff00, r6
    mov.l .L_pool_near_clip_k_220, r4
    add r14, r4
near_clip_loop:
    mov.w @r13+, r12
    mov.w @r13+, r1
    mov.w @r13+, r2
    mov.l r1, @(0, r5)
    mov.l r2, @(4, r5)
    mov.l @r4+, r1
    dmuls.l r1, r12
    mov.l r7, @(16, r6)
    mov #0, r1
    mac.l @r4+, @r5+
    mac.l @r4+, @r5+
    add #-8, r5
    mov.l @r4+, r8
    sts mach, r0
    sts macl, r3
    add #-48, r4
    xtrct r0, r3
    add r8, r3
    mov.l @r4+, r0
    dmuls.l r0, r12
    mov.l r3, @(0, r6)
    mov.l r1, @(20, r6)
    mac.l @r4+, @r5+
    and r6, r3
    mov.l r3, @(4, r10)
    mac.l @r4+, @r5+
    add #-8, r5
    mov.l @r4+, r8
    sts mach, r0
    sts macl, r1
    mov.l @r4+, r2
    dmuls.l r2, r12
    xtrct r0, r1
    add r8, r1
    mac.l @r4+, @r5+
    mac.l @r4+, @r5+
    add #-8, r5
    mov.l @r4+, r8
    sts mach, r0
    sts macl, r2
    xtrct r0, r2
    add r8, r2
    cmp/gt r3, r9
    bt near_clip_to_near
    mov.l @(28, r6), r3
    dmuls.l r3, r1
    neg r2, r2
    sts mach, r0
    dmuls.l r3, r2
    mov.w r0, @(0, r10)
    sts mach, r0
    mov.w r0, @(2, r10)
near_clip_next:
    dt r11
    bf/s near_clip_loop
    add #16, r10
    rts
    add #8, r15
near_clip_to_near:  /* nearer than the near distance */
    mov.l .L_pool_near_clip_near_at, r0
    jmp @r0
    nop
.L_wpool_near_clip_k_ff00:
    .2byte 0xFF00
    .balign 4
.L_pool_near_clip_k_220:
    .4byte 0x00000220
.L_pool_near_clip_near_at:
    .4byte near_clip_near
.L_pool_near_clip_shadow_at:
    .4byte DAT_060565E4  /* the car shadow model */
.L_pool_near_clip_k_all:
    .4byte 0x7FFFFFFF
    .balign 4
