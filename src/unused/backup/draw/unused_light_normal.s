/* unused_light_normal: CCE's 0602E320-0602E6C3
 * r1 = the brightness of a polygon's normal under the light, -16 to 15. */
    .global unused_light_normal
unused_light_normal:
    mov #0x40, r5
    add r14, r5
    mov.l @r5+, r6
    add #0x20, r4
    mov.l @r4+, r0
    dmuls.l r0, r6
    mac.l @r4+, @r5+
    mac.l @r4+, @r5+
    add #-0x1C, r4
    add #-0x8, r5
    sts mach, r0
    sts macl, r3
    mov.l @r4+, r1
    dmuls.l r1, r6
    xtrct r0, r3
    mov.l r3, @-r15
    mac.l @r4+, @r5+
    mac.l @r4+, @r5+
    add #-0x1C, r4
    add #-0x8, r5
    sts mach, r0
    sts macl, r2
    mov.l @r4+, r1
    dmuls.l r1, r6
    xtrct r0, r2
    mov.l r2, @-r15
    mac.l @r4+, @r5+
    mac.l @r4+, @r5+
    mov #0x50, r5
    add r14, r5
    sts mach, r0
    sts macl, r1
    xtrct r0, r1
    mov.l @r5+, r0
    dmuls.l r1, r0
    mac.l @r5+, @r15+
    mac.l @r5+, @r15+
    mov #-0x10, r2
    mov #0xF, r3
    sts mach, r1
    cmp/ge r2, r1
    bf .L_0602E37C
    cmp/gt r3, r1
    bt .L_0602E380
    rts
    nop
.L_0602E37C:
    rts
    mov r2, r1
.L_0602E380:
    rts
    mov r3, r1
.L_0602E384:
    mov r10, r1
    mov r11, r2
    mov #0x60, r3
    bsr unused_cut_edge_near
    add r14, r3
    mov r10, r1
    mov r13, r2
    mov #0x70, r3
    bsr unused_cut_edge_near
    add r14, r3
    mov.l @(4, r11), r1
    mov.l @(4, r13), r2
    cmp/gt r1, r2
    bt .L_0602E3BC
    mov #0x60, r10
    bsr unused_polygon_quad_whole
    add r14, r10
    mov #0x70, r10
    add r14, r10
    mov #0x60, r11
    add r14, r11
    mov.b @(128, gbr), r0
    and #0xF1, r0
    or #0x6, r0
    mov.b r0, @(128, gbr)
    bra .L_0602DF62
    mov r13, r12
    nop
.L_0602E3BC:
    mov #0x70, r10
    bsr unused_polygon_quad_whole
    add r14, r10
    mov #0x60, r10
    add r14, r10
    mov #0x70, r12
    mov.b @(128, gbr), r0
    and #0xF1, r0
    or #0x6, r0
    mov.b r0, @(128, gbr)
    bra .L_0602DF62
    add r14, r12
.L_0602E3D4:
    mov r11, r1
    mov r12, r2
    mov #0x60, r3
    bsr unused_cut_edge_near
    add r14, r3
    mov r11, r1
    mov r10, r2
    mov #0x70, r3
    bsr unused_cut_edge_near
    add r14, r3
    mov.l @(4, r12), r1
    mov.l @(4, r10), r2
    cmp/gt r1, r2
    bt .L_0602E408
    mov #0x60, r11
    bsr unused_polygon_quad_whole
    add r14, r11
    mov #0x70, r11
    add r14, r11
    mov #0x60, r12
    mov.b @(128, gbr), r0
    and #0xF1, r0
    or #0x6, r0
    mov.b r0, @(128, gbr)
    bra .L_0602DF62
    add r14, r12
.L_0602E408:
    mov #0x70, r11
    bsr unused_polygon_quad_whole
    add r14, r11
    mov #0x70, r10
    add r14, r10
    mov #0x60, r11
    mov.b @(128, gbr), r0
    and #0xF1, r0
    or #0x6, r0
    mov.b r0, @(128, gbr)
    bra .L_0602DF62
    add r14, r11
.L_0602E420:
    mov r11, r1
    mov r12, r2
    mov #0x60, r3
    bsr unused_cut_edge_near
    add r14, r3
    mov r10, r1
    mov r13, r2
    mov #0x70, r3
    bsr unused_cut_edge_near
    add r14, r3
    mov #0x60, r11
    add r14, r11
    mov #0x70, r10
    bra .L_0602DF26
    add r14, r10
    nop
.L_0602E440:
    mov r12, r1
    mov r13, r2
    mov #0x60, r3
    bsr unused_cut_edge_near
    add r14, r3
    mov r12, r1
    mov r11, r2
    mov #0x70, r3
    bsr unused_cut_edge_near
    add r14, r3
    mov.l @(4, r13), r1
    mov.l @(4, r11), r2
    cmp/gt r1, r2
    bt .L_0602E478
    mov #0x60, r12
    bsr unused_polygon_quad_whole
    add r14, r12
    mov r11, r10
    mov #0x70, r11
    add r14, r11
    mov #0x60, r12
    mov.b @(128, gbr), r0
    and #0xF1, r0
    or #0x6, r0
    mov.b r0, @(128, gbr)
    bra .L_0602DF62
    add r14, r12
    nop
.L_0602E478:
    mov #0x70, r12
    bsr unused_polygon_quad_whole
    add r14, r12
    mov r13, r10
    mov #0x70, r11
    add r14, r11
    mov #0x60, r12
    mov.b @(128, gbr), r0
    and #0xF1, r0
    or #0x6, r0
    mov.b r0, @(128, gbr)
    bra .L_0602DF62
    add r14, r12
    nop
.L_0602E494:
    mov r12, r1
    mov r13, r2
    mov #0x60, r3
    bsr unused_cut_edge_near
    add r14, r3
    mov r11, r1
    mov r10, r2
    mov #0x70, r3
    bsr unused_cut_edge_near
    add r14, r3
    mov #0x70, r11
    add r14, r11
    mov #0x60, r12
    bra .L_0602DF26
    add r14, r12
    nop
.L_0602E4B4:
    mov r12, r1
    mov r13, r2
    mov #0x60, r3
    bsr unused_cut_edge_near
    add r14, r3
    mov r10, r1
    mov r13, r2
    mov #0x70, r3
    bsr unused_cut_edge_near
    add r14, r3
    mov r13, r11
    mov #0x70, r12
    add r14, r12
    mov #0x60, r10
    mov.b @(128, gbr), r0
    and #0xF1, r0
    or #0x6, r0
    mov.b r0, @(128, gbr)
    bra .L_0602DF62
    add r14, r10
.L_0602E4DC:
    mov r13, r1
    mov r10, r2
    mov #0x60, r3
    bsr unused_cut_edge_near
    add r14, r3
    mov r13, r1
    mov r12, r2
    mov #0x70, r3
    bsr unused_cut_edge_near
    add r14, r3
    mov.l @(4, r10), r1
    mov.l @(4, r12), r2
    cmp/gt r1, r2
    bt .L_0602E514
    mov #0x60, r13
    bsr unused_polygon_quad_whole
    add r14, r13
    mov #0x60, r10
    add r14, r10
    mov r12, r11
    mov #0x70, r12
    mov.b @(128, gbr), r0
    and #0xF1, r0
    or #0x6, r0
    mov.b r0, @(128, gbr)
    bra .L_0602DF62
    add r14, r12
    nop
.L_0602E514:
    mov #0x70, r13
    bsr unused_polygon_quad_whole
    add r14, r13
    mov #0x70, r11
    add r14, r11
    mov #0x60, r12
    mov.b @(128, gbr), r0
    and #0xF1, r0
    or #0x6, r0
    mov.b r0, @(128, gbr)
    bra .L_0602DF62
    add r14, r12
.L_0602E52C:
    mov r10, r1
    mov r11, r2
    mov #0x60, r3
    bsr unused_cut_edge_near
    add r14, r3
    mov r13, r1
    mov r12, r2
    mov #0x70, r3
    bsr unused_cut_edge_near
    add r14, r3
    mov #0x60, r10
    add r14, r10
    mov #0x70, r13
    bra .L_0602DF26
    add r14, r13
    nop
.L_0602E54C:
    mov r11, r1
    mov r12, r2
    mov #0x60, r3
    bsr unused_cut_edge_near
    add r14, r3
    mov r13, r1
    mov r12, r2
    mov #0x70, r3
    bsr unused_cut_edge_near
    add r14, r3
    mov #0x60, r10
    add r14, r10
    mov r12, r11
    mov #0x70, r12
    mov.b @(128, gbr), r0
    and #0xF1, r0
    or #0x6, r0
    mov.b r0, @(128, gbr)
    bra .L_0602DF62
    add r14, r12
.L_0602E574:
    mov r13, r1
    mov r10, r2
    mov #0x60, r3
    bsr unused_cut_edge_near
    add r14, r3
    mov r12, r1
    mov r11, r2
    mov #0x70, r3
    bsr unused_cut_edge_near
    add r14, r3
    mov #0x70, r12
    add r14, r12
    mov #0x60, r13
    bra .L_0602DF26
    add r14, r13
    nop
.L_0602E594:
    mov r10, r1
    mov r11, r2
    mov #0x60, r3
    bsr unused_cut_edge_near
    add r14, r3
    mov r12, r1
    mov r11, r2
    mov #0x70, r3
    bsr unused_cut_edge_near
    add r14, r3
    mov #0x60, r10
    add r14, r10
    mov #0x70, r12
    mov.b @(128, gbr), r0
    and #0xF1, r0
    or #0x6, r0
    mov.b r0, @(128, gbr)
    bra .L_0602DF62
    add r14, r12
    nop
.L_0602E5BC:
    mov r13, r1
    mov r10, r2
    mov #0x60, r3
    bsr unused_cut_edge_near
    add r14, r3
    mov r11, r1
    mov r10, r2
    mov #0x70, r3
    bsr unused_cut_edge_near
    add r14, r3
    mov #0x70, r11
    add r14, r11
    mov #0x60, r12
    mov.b @(128, gbr), r0
    and #0xF1, r0
    or #0x6, r0
    mov.b r0, @(128, gbr)
    bra .L_0602DF62
    add r14, r12
    nop
.L_0602E5E4:
    mov r10, r1
    mov r11, r2
    mov #0x60, r3
    bsr unused_cut_edge_near
    add r14, r3
    mov r10, r1
    mov r12, r2
    mov #0x70, r3
    bsr unused_cut_edge_near
    add r14, r3
    mov #0x60, r10
    add r14, r10
    mov #0x70, r13
    mov.b @(128, gbr), r0
    and #0xF1, r0
    mov.b r0, @(128, gbr)
    bra .L_0602DF26
    add r14, r13
.L_0602E608:
    mov r11, r1
    mov r12, r2
    mov #0x60, r3
    bsr unused_cut_edge_near
    add r14, r3
    mov r11, r1
    mov r10, r2
    mov #0x70, r3
    bsr unused_cut_edge_near
    add r14, r3
    mov r12, r13
    mov #0x70, r11
    add r14, r11
    mov #0x60, r12
    mov.b @(128, gbr), r0
    and #0xF1, r0
    mov.b r0, @(128, gbr)
    bra .L_0602DF26
    add r14, r12
    nop
.L_0602E630:
    mov r11, r1
    mov r12, r2
    mov #0x60, r3
    bsr unused_cut_edge_near
    add r14, r3
    mov r10, r1
    mov r12, r2
    mov #0x70, r3
    bsr unused_cut_edge_near
    add r14, r3
    mov #0x70, r10
    add r14, r10
    mov #0x60, r11
    mov.b @(128, gbr), r0
    and #0xF1, r0
    or #0x6, r0
    mov.b r0, @(128, gbr)
    bra .L_0602DF62
    add r14, r11
    nop
.L_0602E658:
    mov r12, r1
    mov r10, r2
    mov #0x60, r3
    bsr unused_cut_edge_near
    add r14, r3
    mov r12, r1
    mov r11, r2
    mov #0x70, r3
    bsr unused_cut_edge_near
    add r14, r3
    mov #0x70, r12
    add r14, r12
    mov #0x60, r13
    mov.b @(128, gbr), r0
    and #0xF1, r0
    mov.b r0, @(128, gbr)
    bra .L_0602DF26
    add r14, r13
.L_0602E67C:
    mov r10, r1
    mov r11, r2
    mov #0x60, r3
    bsr unused_cut_edge_near
    add r14, r3
    mov r12, r1
    mov r11, r2
    mov #0x70, r3
    bsr unused_cut_edge_near
    add r14, r3
    mov #0x60, r10
    add r14, r10
    mov #0x70, r12
    mov.b @(128, gbr), r0
    and #0xF1, r0
    or #0x6, r0
    mov.b r0, @(128, gbr)
    bra .L_0602DF62
    add r14, r12
    nop
.L_0602E6A4:
    mov r12, r1
    mov r10, r2
    mov #0x60, r3
    bsr unused_cut_edge_near
    add r14, r3
    mov r11, r1
    mov r10, r2
    mov #0x70, r3
    bsr unused_cut_edge_near
    add r14, r3
    mov #0x70, r11
    add r14, r11
    mov #0x60, r12
    bra .L_0602DF62
    add r14, r12
    nop
