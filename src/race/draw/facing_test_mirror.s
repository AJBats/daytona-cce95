/* facing_test_mirror: CCE's 06045CCC-06045D03
 * Rewrites the instructions of facing_test (and one of the clipper's) for the mirrored course or
 * the normal one, by r4; and the two in the loops of
 * draw_model_clipped and draw_model: cmp/pz and bt, or cmp/pl and bf. */
    .global facing_test_mirror
facing_test_mirror:
    mova .L_pool_06045CEC, r0
    tst r4, r4
    bt .L_06045CD4
    mova .L_pool_06045CF8, r0
.L_06045CD4:
    mov.l .L_pool_06045DE0, r2
    mov #0x5, r3
.L_06045CD8:
    mov.w @r0+, r1
    mov.w r1, @r2
    dt r3
    bf/s .L_06045CD8
    add #0x2, r2
    mov.l .L_pool_06045DE4, r2
    mov.w @r0+, r1
    mov.w r1, @r2
    mov.l .L_pool_facing_model_clipped, r2
    mov.l .L_pool_facing_model, r3
    tst r4, r4
    mov #0x11, r0
    bt/s 1f
    mov #-0x77, r1
    mov #0x15, r0
    mov #-0x75, r1
1:  mov.b r0, @(1, r2)
    mov.b r0, @(1, r3)
    mov r1, r0
    mov.b r0, @(2, r2)
    rts
    mov.b r0, @(2, r3)
    .balign 4
.L_pool_facing_model:
    .4byte model_facing
.L_pool_facing_model_clipped:
    .4byte model_clipped_facing
.L_pool_06045CEC:
    .2byte 0x4011
.L_wpool_06045CEE:
    .2byte 0x8B00
    lds.l @r15+, pr
.L_06045CF2:
    rts
    nop
    mov r6, r8
    .balign 4
.L_pool_06045CF8:
    .2byte 0x4015
.L_wpool_06045CFA:
    .2byte 0x8900
.L_wpool_06045CFC:
    .2byte 0x4F26
.L_06045CFE:
    rts
    nop
    neg r6, r8
