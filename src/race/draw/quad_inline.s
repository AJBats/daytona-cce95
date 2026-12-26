/* quad_inline: ours, not in CCE
 * Macros: steps of the quad loops of draw_model_clipped and draw_model, each what one of CCE's routines does. r10 to
 * r13 = the corners' transformed points, r14 and GBR = the render context, the polygon's attribute at @(128, gbr). */

    /* quad_depth: r4 = the depth. In: r4 to r7 = the corners' depths. Uses r0, r1. */
    .macro quad_depth_inline
    mov.w @(128, gbr), r0
    tst #0x4, r0
    bt .Ldepth_not_farthest\@
    cmp/ge r7, r4
    bt 1f
    mov r7, r4
1:  cmp/ge r6, r4
    bt 1f
    mov r6, r4
1:  cmp/ge r5, r4
    bt 1f
    mov r5, r4
1:  tst #0x2, r0
    bt .Ldepth_have_depth\@
    mov #0x4, r1
    shll16 r1
    bra .Ldepth_have_depth\@
    add r1, r4
.Ldepth_not_farthest\@:
    tst #0x8, r0
    bf .Ldepth_other_depth\@
    tst #0x2, r0
    bt .Ldepth_mean\@
    cmp/ge r7, r4
    bf 1f
    mov r7, r4
1:  cmp/ge r6, r4
    bf 1f
    mov r6, r4
1:  cmp/ge r5, r4
    bf .Ldepth_have_depth\@
    bra .Ldepth_have_depth\@
    mov r5, r4
.Ldepth_mean\@:
    add r5, r4
    add r6, r4
    add r7, r4
    bra .Ldepth_have_depth\@
    shlr2 r4
.Ldepth_other_depth\@:
    bsr quad_depth
    nop
.Ldepth_have_depth\@:
    .endm

    /* facing_test, for a polygon whose attribute asks for it: goes on to \away if the quad faces away. The word at \word and the one after it are
     * facing_test_mirror's to turn round: cmp/pz and bt, or cmp/pl and bf. The cross product of two edges,
     * (x1 - x0)(y2 - y1) + (x2 - x1)(y0 - y1), each difference in 16 bits. Uses r0 to r3, r5, r6. */
    .macro facing_test_inline away, word
    mov.w @(128, gbr), r0
    tst #0x10, r0
    bt .Lfacing_shown\@
    mov.l @r11, r1
    mov.l @r12, r2
    swap.w r1, r3
    mov.l @r10, r0
    swap.w r2, r5
    sub r3, r5
    sub r1, r2
    swap.w r0, r6
    sub r6, r3
    muls.w r3, r2
    sub r1, r0
    sts macl, r2
    muls.w r5, r0
    sts macl, r0
    add r2, r0
\word:
    cmp/pz r0
    bt \away
.Lfacing_shown\@:
    .endm

    /* fill_command for a quad with a texture and no light, whose command is at r7. Leaves r2 = the draw mode and colour
     * bank, for @(4, r7). In: r0 = the attribute. Uses r0 to r3. \distorted: a word 0x1002 near by. */
    .macro fill_texture_inline distorted
    shlr8 r0
    mov.w \distorted, r1
    and #0x30, r0
    or r1, r0
    mov.w r0, @(0, r7)
    mov.w @(130, gbr), r0
    mov.l @(40, r14), r1
    add r0, r1
    mov.l @(148, gbr), r0
    mov.l @r1, r2
    mov.l @(4, r1), r3
    or r0, r2
    mov.l r3, @(8, r7)
    .endm
