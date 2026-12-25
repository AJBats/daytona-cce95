/* unused_model_quad: CCE's 0602DD8C-0602DDDD
 * One four-cornered polygon of a model: left out if a corner is marked, else its commands go to the
 * list. */
    .global unused_model_quad
unused_model_quad:
    sts.l pr, @-r15
    bsr unused_load_quad_corners
    mov.l @(28, r14), r1
    mov.l @(4, r10), r0
    mov.l @(4, r11), r1
    or r1, r0
    mov.l @(4, r12), r1
    or r1, r0
    mov.l @(4, r13), r1
    or r1, r0
    tst #0x2, r0
    bf .L_0602DDD8
    mov.w @(128, gbr), r0
    tst #0x10, r0
    bt .L_0602DDAE
    bsr unused_facing_test
    mov r15, r7
.L_0602DDAE:
    bsr unused_fill_command
    mov.w @(136, gbr), r0
    mov.l @(0, r10), r0
    mov.l @(0, r11), r1
    mov.l @(0, r12), r2
    mov.l @(0, r13), r3
    mov.l r0, @(12, r7)
    mov.l r1, @(16, r7)
    mov.l r2, @(20, r7)
    mov.l r3, @(24, r7)
    bsr unused_quad_depth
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
.L_0602DDD8:
    lds.l @r15+, pr
    rts
    nop
