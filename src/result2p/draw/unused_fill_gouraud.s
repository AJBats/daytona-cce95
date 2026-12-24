/* unused_fill_gouraud: CCE's 0602B362-0602B3DB
 * Writes a gouraud table with the light of each of a polygon's corners. */
    .global unused_fill_gouraud
unused_fill_gouraud:
    mov.w @(144, gbr), r0
    mov.w r0, @(28, r7)
    mov r0, r1
    add #0x1, r0
    mov.w r0, @(144, gbr)
    mov.l .L_pool_0602B3CC, r2
    shll2 r1
    shll r1
    add r2, r1
    mov.b @(128, gbr), r0
    mov #0xE, r2
    and r0, r2
    mova DAT_0602B3D0, r0
    mov.w @(r0, r2), r0
    braf r0
    mov.w @(8, r10), r0
.L_base_0602B382:
.L_0602B382:
    mov.w r0, @r1
    mov.w @(8, r11), r0
    mov.w r0, @(2, r1)
    mov.w @(8, r12), r0
    mov.w r0, @(4, r1)
    mov.w @(8, r13), r0
    rts
    mov.w r0, @(6, r1)
.L_0602B392:
    mov.w r0, @r1
    mov.w r0, @(2, r1)
    mov.w @(8, r11), r0
    mov.w r0, @(4, r1)
    mov.w @(8, r12), r0
    rts
    mov.w r0, @(6, r1)
.L_0602B3A0:
    mov.w r0, @r1
    mov.w @(8, r11), r0
    mov.w r0, @(2, r1)
    mov.w r0, @(4, r1)
    mov.w @(8, r12), r0
    rts
    mov.w r0, @(6, r1)
.L_0602B3AE:
    mov.w r0, @r1
    mov.w @(8, r11), r0
    mov.w r0, @(2, r1)
    mov.w @(8, r12), r0
    mov.w r0, @(4, r1)
    rts
    mov.w r0, @(6, r1)
.L_0602B3BC:
    mov.w r0, @r1
    mov.w r0, @(6, r1)
    mov.w @(8, r11), r0
    mov.w r0, @(2, r1)
    mov.w @(8, r12), r0
    rts
    mov.w r0, @(4, r1)
    .2byte 0x0000
    .balign 4
.L_pool_0602B3CC:
    .4byte 0x0601B000
    .balign 4
DAT_0602B3D0:
    .2byte .L_0602B382 - .L_base_0602B382
    .2byte .L_0602B392 - .L_base_0602B382
    .2byte .L_0602B3A0 - .L_base_0602B382
    .2byte .L_0602B3AE - .L_base_0602B382
    .2byte .L_0602B3BC - .L_base_0602B382
    .2byte 0x0009
