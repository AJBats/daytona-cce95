/* unused_draw_billboard: CCE's 0602BBCC-0602BC27
 * Draws a model of one flat quad that always faces the camera: only the matrix's position counts.
 * r6 multiplies its width. */
    .global unused_draw_billboard
unused_draw_billboard:
    stc.l gbr, @-r15
    sts.l pr, @-r15
    mov.l r14, @-r15
    mov.l .L_DAT_06057800_0602BCC0, r14
    mov #-0x20, r1
    mov.w @(2, r1), r0
    cmp/pz r0
    bt .L_0602BBDE
    mov.l .L_DAT_06057C00_0602BCC4, r14
.L_0602BBDE:
    ldc r14, gbr
    mov.l r4, @(44, r14)
    mov.l r5, @(48, r14)
    mov.w @(168, gbr), r0
    add #0x4, r0
    mov.w r0, @(168, gbr)
    mov.w @(170, gbr), r0
    add #0x1, r0
    mov.w r0, @(170, gbr)
    mov.l @(12, r5), r0
    add r5, r0
    add #0x8, r0
    mov.l r0, @(40, r14)
    mov.l @(136, gbr), r0
    extu.w r0, r1
    shlr16 r0
    cmp/hs r1, r0
    bt .L_0602BC1C
    bsr unused_billboard_points
    mov r5, r1
    mov.l @(48, r14), r1
    mov.l @(8, r1), r8
    add r1, r8
    mov.l @(136, gbr), r0
    extu.w r0, r1
    shlr16 r0
    cmp/hs r1, r0
    bt .L_0602BC1C
    mov.l @r8+, r0
    bsr unused_model_quad
    mov.l r0, @(128, gbr)
.L_0602BC1C:
    mov.l @(44, r14), r4
    mov.l @r15+, r14
    lds.l @r15+, pr
    rts
    ldc.l @r15+, gbr
    nop
