/* polygon_quad: CCE's 06045B74-06045C3B
 * A four-cornered polygon by its clip result (a jump table), then its commands. */
    .global polygon_quad
polygon_quad:
    bt .L_06045BC4
    mov r0, r1
    mova .L_pool_06045B80, r0
    mov.w @(r0, r1), r1
    braf r1
    sts.l pr, @-r15
.L_base_06045B80:  /* the table below counts from here */
    .balign 4
.L_pool_06045B80:
    .2byte .L_06045BC4 - .L_base_06045B80
    .2byte quad_near_cases - .L_base_06045B80
    .2byte .L_06046074 - .L_base_06045B80
    .2byte .L_060460C0 - .L_base_06045B80
    .2byte .L_060460E0 - .L_base_06045B80
    .2byte .L_06045BBC - .L_base_06045B80
    .2byte .L_06046134 - .L_base_06045B80
    .2byte .L_06046154 - .L_base_06045B80
    .2byte .L_0604617C - .L_base_06045B80
    .2byte .L_060461CC - .L_base_06045B80
    .2byte .L_06045BBC - .L_base_06045B80
    .2byte .L_060461EC - .L_base_06045B80
    .2byte .L_06046214 - .L_base_06045B80
    .2byte .L_06046234 - .L_base_06045B80
    .2byte .L_0604625C - .L_base_06045B80
    .2byte .L_06045BBC - .L_base_06045B80
    /* polygon_triangle (CCE's 06045BA0): polygon_quad for three corners. */
    .global polygon_triangle
polygon_triangle:
xref_06045BA0:
    bt .L_06045C00
    mov r0, r1
    mova .L_pool_06045BAC, r0
    mov.w @(r0, r1), r1
    braf r1
    sts.l pr, @-r15
.L_base_06045BAC:  /* the table below counts from here */
    .balign 4
.L_pool_06045BAC:
    .2byte .L_06045C00 - .L_base_06045BAC
    .2byte .L_06046284 - .L_base_06045BAC
    .2byte .L_060462A8 - .L_base_06045BAC
    .2byte .L_060462D0 - .L_base_06045BAC
    .2byte .L_060462F8 - .L_base_06045BAC
    .2byte .L_0604631C - .L_base_06045BAC
    .2byte .L_06046344 - .L_base_06045BAC
    .2byte .L_06045BBC - .L_base_06045BAC
.L_06045BBC:
    lds.l @r15+, pr
    rts
    nop
    nop
.L_06045BC4:
xref_06045BC4:
    sts.l pr, @-r15
xref_06045BC6:
    mov.w @(128, gbr), r0
    tst #0x10, r0
    bt .L_06045BD0
    bsr facing_test
    mov r15, r7
.L_06045BD0:
    bsr quad_depth
    mov.w @(128, gbr), r0
    mov.l @(4, r14), r0
    cmp/ge r0, r4
    bt .L_06045BF8
    mov r4, r0
    mov.l r0, @(156, gbr)
    bsr fill_command
    mov.w @(136, gbr), r0
    bsr quad_to_screen
    mov.w @(128, gbr), r0
    /* == Ultimate: vdp1x == */
    /* A polygon's commands, written (at slot @(136,gbr), @(155,gbr) slots of */
    /* them; GBR the list area's context at 06057800 or 06057C00), go into its */
    /* depth's list (06045E06, which returns its last slot) and the area's count */
    /* past them: the common tail of CCE's quad and triangle routines (06045BC4, */
    /* 06045C00; the near plane's pieces come through them too). A polygon whose */
    /* attribute has bit 14 or 15 set (tools/vdp1x.py marks the course's */
    /* polygons with a texture that has strips, and the car effects' smoke and */
    /* sparks; CCE masks both bits off everywhere else) goes through the block's */
    /* emit entry (06015140 + 28) while the block is there: it cuts the */
    /* polygon's quads and links the pieces in itself, leaves an effect out, or */
    /* hands back to the tail here. The triangle routine's tail is the quad */
    /* routine's; the count is the link's return + 4 (its own sum of */
    /* @(155,gbr), shorter). */
vdp1x_face_tail:
    mov.b @(128, gbr), r0  /* the attribute's high byte */
DAT_06045BE8:
    tst #192, r0
    bf vdp1x_face_marked
vdp1x_face_link:
    mov.l @(156, gbr), r0  /* the polygon's depth */
    mov r0, r4
    bsr bucket_add
    mov.w @(136, gbr), r0
    add #4, r0
    mov.w r0, @(136, gbr)
.L_06045BF8:
vdp1x_face_out:  /* 06045BF8, also the way out past the far plane */
    lds.l @r15+, pr
    rts
    nop
    nop
.L_06045C00:
    sts.l pr, @-r15
xref_06045C02:
    mov.w @(128, gbr), r0
    tst #0x10, r0
    bt .L_06045C0C
    bsr facing_test
    mov r15, r7
.L_06045C0C:
    bsr triangle_depth
    mov.w @(128, gbr), r0
    mov.l @(4, r14), r0
    cmp/ge r0, r4
    /* == Ultimate: vdp1x == */
    bt vdp1x_face_out  /* past the far plane (was 06045C34) */
    mov r4, r0
    mov.l r0, @(156, gbr)
    bsr fill_command
    mov.w @(136, gbr), r0
    bsr triangle_to_screen
    mov.w @(128, gbr), r0
    /* == Ultimate: vdp1x == */
    bra DAT_06045BE8
    mov.b @(128, gbr), r0
vdp1x_face_marked:
    mov.l .L_pool_vdp1x_vx_block, r1
    mov.w @r1, r2
    mov.w .L_wpool_vdp1x_vx_magic, r3
    cmp/eq r2, r3
    bf vdp1x_face_link
    add #28, r1  /* the block's emit entry, r0 the depth */
    jmp @r1
    mov.l @(156, gbr), r0
.L_wpool_vdp1x_vx_magic:
    .2byte 0x5658
    .balign 4
.L_pool_vdp1x_vx_block:
    .4byte 0x06015140
