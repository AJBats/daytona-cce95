/* ai_shove: CCE's 0603F504-0603F533
 * Moves a computer's car by (r1, r3), keeping its place across the path in step. */
    .global ai_shove
ai_shove:
    bra .L_0603F512
    sts.l pr, @-r15
    /* ai_shove_by_step (CCE's 0603F508): ai_shove by the car's own last step. */
    .global ai_shove_by_step
ai_shove_by_step:
    sts.l pr, @-r15
    mov #0x54, r4
    add r14, r4
    mov.l @(0, r4), r1
    mov.l @(8, r4), r3
.L_0603F512:
    mov.w @(146, gbr), r0
    mov.l r0, @-r15
    bsr split_along
    extu.w r0, r6
    mov.l @(0, r14), r2
    mov.l @(8, r14), r4
    add r1, r2
    add r3, r4
    mov.l r2, @(0, r14)
    mov.l r4, @(8, r14)
    mov.l @(76, gbr), r0
    add r10, r0
    mov r10, r7
    mov.l @r15+, r5
    lds.l @r15+, pr
    bra ai_place_in_lane
    mov.l r0, @(76, gbr)
