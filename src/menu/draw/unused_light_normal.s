/* unused_light_normal: CCE's 06038D60-06039103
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
    bf .L_06038DBC
    cmp/gt r3, r1
    bt .L_06038DC0
    rts
    nop
.L_06038DBC:
    rts
    mov r2, r1
.L_06038DC0:
    rts
    mov r3, r1
.L_06038DC4:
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
    bt .L_06038DFC
    mov #0x60, r10
    bsr polygon_quad_whole
    add r14, r10
    mov #0x70, r10
    add r14, r10
    mov #0x60, r11
    add r14, r11
    mov.b @(128, gbr), r0
    and #0xF1, r0
    or #0x6, r0
    mov.b r0, @(128, gbr)
    bra .L_060389A2
    mov r13, r12
    nop
.L_06038DFC:
    mov #0x70, r10
    bsr polygon_quad_whole
    add r14, r10
    mov #0x60, r10
    add r14, r10
    mov #0x70, r12
    mov.b @(128, gbr), r0
    and #0xF1, r0
    or #0x6, r0
    mov.b r0, @(128, gbr)
    bra .L_060389A2
    add r14, r12
.L_06038E14:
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
    bt .L_06038E48
    mov #0x60, r11
    bsr polygon_quad_whole
    add r14, r11
    mov #0x70, r11
    add r14, r11
    mov #0x60, r12
    mov.b @(128, gbr), r0
    and #0xF1, r0
    or #0x6, r0
    mov.b r0, @(128, gbr)
    bra .L_060389A2
    add r14, r12
.L_06038E48:
    mov #0x70, r11
    bsr polygon_quad_whole
    add r14, r11
    mov #0x70, r10
    add r14, r10
    mov #0x60, r11
    mov.b @(128, gbr), r0
    and #0xF1, r0
    or #0x6, r0
    mov.b r0, @(128, gbr)
    bra .L_060389A2
    add r14, r11
.L_06038E60:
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
    bra .L_06038966
    add r14, r10
    nop
.L_06038E80:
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
    bt .L_06038EB8
    mov #0x60, r12
    bsr polygon_quad_whole
    add r14, r12
    mov r11, r10
    mov #0x70, r11
    add r14, r11
    mov #0x60, r12
    mov.b @(128, gbr), r0
    and #0xF1, r0
    or #0x6, r0
    mov.b r0, @(128, gbr)
    bra .L_060389A2
    add r14, r12
    nop
.L_06038EB8:
    mov #0x70, r12
    bsr polygon_quad_whole
    add r14, r12
    mov r13, r10
    mov #0x70, r11
    add r14, r11
    mov #0x60, r12
    mov.b @(128, gbr), r0
    and #0xF1, r0
    or #0x6, r0
    mov.b r0, @(128, gbr)
    bra .L_060389A2
    add r14, r12
    nop
.L_06038ED4:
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
    bra .L_06038966
    add r14, r12
    nop
.L_06038EF4:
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
    bra .L_060389A2
    add r14, r10
.L_06038F1C:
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
    bt .L_06038F54
    mov #0x60, r13
    bsr polygon_quad_whole
    add r14, r13
    mov #0x60, r10
    add r14, r10
    mov r12, r11
    mov #0x70, r12
    mov.b @(128, gbr), r0
    and #0xF1, r0
    or #0x6, r0
    mov.b r0, @(128, gbr)
    bra .L_060389A2
    add r14, r12
    nop
.L_06038F54:
    mov #0x70, r13
    bsr polygon_quad_whole
    add r14, r13
    mov #0x70, r11
    add r14, r11
    mov #0x60, r12
    mov.b @(128, gbr), r0
    and #0xF1, r0
    or #0x6, r0
    mov.b r0, @(128, gbr)
    bra .L_060389A2
    add r14, r12
.L_06038F6C:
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
    bra .L_06038966
    add r14, r13
    nop
.L_06038F8C:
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
    bra .L_060389A2
    add r14, r12
.L_06038FB4:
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
    bra .L_06038966
    add r14, r13
    nop
.L_06038FD4:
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
    bra .L_060389A2
    add r14, r12
    nop
.L_06038FFC:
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
    bra .L_060389A2
    add r14, r12
    nop
.L_06039024:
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
    bra .L_06038966
    add r14, r13
.L_06039048:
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
    bra .L_06038966
    add r14, r12
    nop
.L_06039070:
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
    bra .L_060389A2
    add r14, r11
    nop
.L_06039098:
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
    bra .L_06038966
    add r14, r13
.L_060390BC:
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
    bra .L_060389A2
    add r14, r12
    nop
.L_060390E4:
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
    bra .L_060389A2
    add r14, r12
    nop
