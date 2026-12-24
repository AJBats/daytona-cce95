/* light_normal: CCE's 060340B8-0603445B
 * r1 = the brightness of a polygon's normal under the light, -16 to 15. */
    .global light_normal
light_normal:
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
    bf .L_06034114
    cmp/gt r3, r1
    bt .L_06034118
    rts
    nop
.L_06034114:
    rts
    mov r2, r1
.L_06034118:
    rts
    mov r3, r1
.L_0603411C:
    mov r10, r1
    mov r11, r2
    mov #0x60, r3
    bsr cut_edge_near
    add r14, r3
    mov r10, r1
    mov r13, r2
    mov #0x70, r3
    bsr cut_edge_near
    add r14, r3
    mov.l @(4, r11), r1
    mov.l @(4, r13), r2
    cmp/gt r1, r2
    bt .L_06034154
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
    bra .L_06033CFA
    mov r13, r12
    nop
.L_06034154:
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
    bra .L_06033CFA
    add r14, r12
.L_0603416C:
    mov r11, r1
    mov r12, r2
    mov #0x60, r3
    bsr cut_edge_near
    add r14, r3
    mov r11, r1
    mov r10, r2
    mov #0x70, r3
    bsr cut_edge_near
    add r14, r3
    mov.l @(4, r12), r1
    mov.l @(4, r10), r2
    cmp/gt r1, r2
    bt .L_060341A0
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
    bra .L_06033CFA
    add r14, r12
.L_060341A0:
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
    bra .L_06033CFA
    add r14, r11
.L_060341B8:
    mov r11, r1
    mov r12, r2
    mov #0x60, r3
    bsr cut_edge_near
    add r14, r3
    mov r10, r1
    mov r13, r2
    mov #0x70, r3
    bsr cut_edge_near
    add r14, r3
    mov #0x60, r11
    add r14, r11
    mov #0x70, r10
    bra .L_06033CBE
    add r14, r10
    nop
.L_060341D8:
    mov r12, r1
    mov r13, r2
    mov #0x60, r3
    bsr cut_edge_near
    add r14, r3
    mov r12, r1
    mov r11, r2
    mov #0x70, r3
    bsr cut_edge_near
    add r14, r3
    mov.l @(4, r13), r1
    mov.l @(4, r11), r2
    cmp/gt r1, r2
    bt .L_06034210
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
    bra .L_06033CFA
    add r14, r12
    nop
.L_06034210:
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
    bra .L_06033CFA
    add r14, r12
    nop
.L_0603422C:
    mov r12, r1
    mov r13, r2
    mov #0x60, r3
    bsr cut_edge_near
    add r14, r3
    mov r11, r1
    mov r10, r2
    mov #0x70, r3
    bsr cut_edge_near
    add r14, r3
    mov #0x70, r11
    add r14, r11
    mov #0x60, r12
    bra .L_06033CBE
    add r14, r12
    nop
.L_0603424C:
    mov r12, r1
    mov r13, r2
    mov #0x60, r3
    bsr cut_edge_near
    add r14, r3
    mov r10, r1
    mov r13, r2
    mov #0x70, r3
    bsr cut_edge_near
    add r14, r3
    mov r13, r11
    mov #0x70, r12
    add r14, r12
    mov #0x60, r10
    mov.b @(128, gbr), r0
    and #0xF1, r0
    or #0x6, r0
    mov.b r0, @(128, gbr)
    bra .L_06033CFA
    add r14, r10
.L_06034274:
    mov r13, r1
    mov r10, r2
    mov #0x60, r3
    bsr cut_edge_near
    add r14, r3
    mov r13, r1
    mov r12, r2
    mov #0x70, r3
    bsr cut_edge_near
    add r14, r3
    mov.l @(4, r10), r1
    mov.l @(4, r12), r2
    cmp/gt r1, r2
    bt .L_060342AC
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
    bra .L_06033CFA
    add r14, r12
    nop
.L_060342AC:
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
    bra .L_06033CFA
    add r14, r12
.L_060342C4:
    mov r10, r1
    mov r11, r2
    mov #0x60, r3
    bsr cut_edge_near
    add r14, r3
    mov r13, r1
    mov r12, r2
    mov #0x70, r3
    bsr cut_edge_near
    add r14, r3
    mov #0x60, r10
    add r14, r10
    mov #0x70, r13
    bra .L_06033CBE
    add r14, r13
    nop
.L_060342E4:
    mov r11, r1
    mov r12, r2
    mov #0x60, r3
    bsr cut_edge_near
    add r14, r3
    mov r13, r1
    mov r12, r2
    mov #0x70, r3
    bsr cut_edge_near
    add r14, r3
    mov #0x60, r10
    add r14, r10
    mov r12, r11
    mov #0x70, r12
    mov.b @(128, gbr), r0
    and #0xF1, r0
    or #0x6, r0
    mov.b r0, @(128, gbr)
    bra .L_06033CFA
    add r14, r12
.L_0603430C:
    mov r13, r1
    mov r10, r2
    mov #0x60, r3
    bsr cut_edge_near
    add r14, r3
    mov r12, r1
    mov r11, r2
    mov #0x70, r3
    bsr cut_edge_near
    add r14, r3
    mov #0x70, r12
    add r14, r12
    mov #0x60, r13
    bra .L_06033CBE
    add r14, r13
    nop
.L_0603432C:
    mov r10, r1
    mov r11, r2
    mov #0x60, r3
    bsr cut_edge_near
    add r14, r3
    mov r12, r1
    mov r11, r2
    mov #0x70, r3
    bsr cut_edge_near
    add r14, r3
    mov #0x60, r10
    add r14, r10
    mov #0x70, r12
    mov.b @(128, gbr), r0
    and #0xF1, r0
    or #0x6, r0
    mov.b r0, @(128, gbr)
    bra .L_06033CFA
    add r14, r12
    nop
.L_06034354:
    mov r13, r1
    mov r10, r2
    mov #0x60, r3
    bsr cut_edge_near
    add r14, r3
    mov r11, r1
    mov r10, r2
    mov #0x70, r3
    bsr cut_edge_near
    add r14, r3
    mov #0x70, r11
    add r14, r11
    mov #0x60, r12
    mov.b @(128, gbr), r0
    and #0xF1, r0
    or #0x6, r0
    mov.b r0, @(128, gbr)
    bra .L_06033CFA
    add r14, r12
    nop
.L_0603437C:
    mov r10, r1
    mov r11, r2
    mov #0x60, r3
    bsr cut_edge_near
    add r14, r3
    mov r10, r1
    mov r12, r2
    mov #0x70, r3
    bsr cut_edge_near
    add r14, r3
    mov #0x60, r10
    add r14, r10
    mov #0x70, r13
    mov.b @(128, gbr), r0
    and #0xF1, r0
    mov.b r0, @(128, gbr)
    bra .L_06033CBE
    add r14, r13
.L_060343A0:
    mov r11, r1
    mov r12, r2
    mov #0x60, r3
    bsr cut_edge_near
    add r14, r3
    mov r11, r1
    mov r10, r2
    mov #0x70, r3
    bsr cut_edge_near
    add r14, r3
    mov r12, r13
    mov #0x70, r11
    add r14, r11
    mov #0x60, r12
    mov.b @(128, gbr), r0
    and #0xF1, r0
    mov.b r0, @(128, gbr)
    bra .L_06033CBE
    add r14, r12
    nop
.L_060343C8:
    mov r11, r1
    mov r12, r2
    mov #0x60, r3
    bsr cut_edge_near
    add r14, r3
    mov r10, r1
    mov r12, r2
    mov #0x70, r3
    bsr cut_edge_near
    add r14, r3
    mov #0x70, r10
    add r14, r10
    mov #0x60, r11
    mov.b @(128, gbr), r0
    and #0xF1, r0
    or #0x6, r0
    mov.b r0, @(128, gbr)
    bra .L_06033CFA
    add r14, r11
    nop
.L_060343F0:
    mov r12, r1
    mov r10, r2
    mov #0x60, r3
    bsr cut_edge_near
    add r14, r3
    mov r12, r1
    mov r11, r2
    mov #0x70, r3
    bsr cut_edge_near
    add r14, r3
    mov #0x70, r12
    add r14, r12
    mov #0x60, r13
    mov.b @(128, gbr), r0
    and #0xF1, r0
    mov.b r0, @(128, gbr)
    bra .L_06033CBE
    add r14, r13
.L_06034414:
    mov r10, r1
    mov r11, r2
    mov #0x60, r3
    bsr cut_edge_near
    add r14, r3
    mov r12, r1
    mov r11, r2
    mov #0x70, r3
    bsr cut_edge_near
    add r14, r3
    mov #0x60, r10
    add r14, r10
    mov #0x70, r12
    mov.b @(128, gbr), r0
    and #0xF1, r0
    or #0x6, r0
    mov.b r0, @(128, gbr)
    bra .L_06033CFA
    add r14, r12
    nop
.L_0603443C:
    mov r12, r1
    mov r10, r2
    mov #0x60, r3
    bsr cut_edge_near
    add r14, r3
    mov r11, r1
    mov r10, r2
    mov #0x70, r3
    bsr cut_edge_near
    add r14, r3
    mov #0x70, r11
    add r14, r11
    mov #0x60, r12
    bra .L_06033CFA
    add r14, r12
    nop
