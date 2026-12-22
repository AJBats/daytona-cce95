/* ai_place_in_lane: CCE's 0603ECF0-0603ED5B
 * Moves a computer's car sideways by r7, across the path's direction r5. */
    .global ai_place_in_lane
ai_place_in_lane:
    sts.l pr, @-r15
    mov.l .L_pool_0603F074, r0
    add r0, r15
    mov r15, r13
    mov.l r0, @-r15
    mov.l r7, @-r15
    bra .L_0603ED24
    mov r5, r11
    /* ai_place_in_lane_along (CCE's 0603ED00): The same, with the direction worked out from (r5,
     * r6). */
    .global ai_place_in_lane_along
ai_place_in_lane_along:
xref_0603ED00:
    sts.l pr, @-r15
    mov.l .L_pool_0603F074, r0
    add r0, r15
    mov r15, r13
    mov.l r0, @-r15
    mov.l .L_pool_0603F078, r11
    mov.l r7, @-r15
    mov r6, r4
    tst r4, r4
    bf .L_0603ED1C
    tst r5, r5
    bt .L_0603ED24
    neg r11, r11
    bt .L_0603ED24
.L_0603ED1C:
    mov.l .L_atan2_0603F07C, r0
    jsr @r0
    nop
    neg r0, r11
.L_0603ED24:
    extu.w r11, r11
    mov.l r11, @-r15
    mov #0x0, r4
    mov.l .L_matrix_identity_0603F080, r0
    jsr @r0
    add r13, r4
    mov.l @(0, r14), r5
    mov.l @(8, r14), r7
    mov.l .L_matrix_translate_0603F084, r0
    jsr @r0
    mov #0x0, r6
    mov.l .L_matrix_rotate_y_0603F088, r1
    jsr @r1
    mov.l @r15+, r0
    mov.l .L_matrix_rotate_z_0603F08C, r1
    jsr @r1
    mov.w @(16, gbr), r0
    mov.l @r15+, r1
    mov #0x0, r2
    mov.l .L_transform_xz_0603F090, r0
    jsr @r0
    mov #0x0, r3
    mov.l r1, @(0, r14)
    mov.l @r15+, r0
    sub r0, r15
    lds.l @r15+, pr
    rts
    mov.l r3, @(8, r14)
