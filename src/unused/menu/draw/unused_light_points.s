/* unused_light_points: CCE's 060393A2-060393F7
 * Lights each point of a model that has normals for its points, keeping the brightness with the
 * transformed point. */
    .global unused_light_points
unused_light_points:
    mov.l @(16, r1), r8
    tst r8, r8
    bt .L_060393CC
    add r1, r8
    sts.l pr, @-r15
    mov.w @(0, r1), r0
    mov r0, r11
    mov.l @(28, r14), r10
    nop
.L_060393B4:
    bsr unused_load_normal
    nop
    bsr unused_light_normal
    mov.l @(44, r14), r4
    mova DAT_060393F8, r0
    shll r1
    mov.w @(r0, r1), r0
    mov.w r0, @(8, r10)
    dt r11
    bf/s .L_060393B4
    add #0x10, r10
    lds.l @r15+, pr
.L_060393CC:
    rts
    nop
.L_wpool_060393D0:
    .2byte 0xFF00
    .2byte 0x0000
    .balign 4
.L_pool_060393D4:
    .4byte 0x00000220
    .byte 0x00, 0x00, 0x04, 0x21, 0x08, 0x42, 0x0C, 0x63, 0x10, 0x84, 0x14, 0xA5, 0x18, 0xC6, 0x1C, 0xE7
    .byte 0x21, 0x08, 0x25, 0x29, 0x29, 0x4A, 0x2D, 0x6B, 0x31, 0x8C, 0x35, 0xAD, 0x39, 0xCE, 0x3D, 0xEF
