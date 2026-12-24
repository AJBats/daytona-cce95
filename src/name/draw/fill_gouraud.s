/* fill_gouraud: CCE's 0603403E-060340B7
 * Writes a gouraud table with the light of each of a polygon's corners. */
    .global fill_gouraud
fill_gouraud:
    mov.w @(144, gbr), r0
    mov.w r0, @(28, r7)
    mov r0, r1
    add #0x1, r0
    mov.w r0, @(144, gbr)
    mov.l .L_pool_060340A8, r2
    shll2 r1
    shll r1
    add r2, r1
    mov.b @(128, gbr), r0
    mov #0xE, r2
    and r0, r2
    mova DAT_060340AC, r0
    mov.w @(r0, r2), r0
    braf r0
    mov.w @(8, r10), r0
.L_base_0603405E:
.L_0603405E:
    mov.w r0, @r1
    mov.w @(8, r11), r0
    mov.w r0, @(2, r1)
    mov.w @(8, r12), r0
    mov.w r0, @(4, r1)
    mov.w @(8, r13), r0
    rts
    mov.w r0, @(6, r1)
.L_0603406E:
    mov.w r0, @r1
    mov.w r0, @(2, r1)
    mov.w @(8, r11), r0
    mov.w r0, @(4, r1)
    mov.w @(8, r12), r0
    rts
    mov.w r0, @(6, r1)
.L_0603407C:
    mov.w r0, @r1
    mov.w @(8, r11), r0
    mov.w r0, @(2, r1)
    mov.w r0, @(4, r1)
    mov.w @(8, r12), r0
    rts
    mov.w r0, @(6, r1)
.L_0603408A:
    mov.w r0, @r1
    mov.w @(8, r11), r0
    mov.w r0, @(2, r1)
    mov.w @(8, r12), r0
    mov.w r0, @(4, r1)
    rts
    mov.w r0, @(6, r1)
.L_06034098:
    mov.w r0, @r1
    mov.w r0, @(6, r1)
    mov.w @(8, r11), r0
    mov.w r0, @(2, r1)
    mov.w @(8, r12), r0
    rts
    mov.w r0, @(4, r1)
    .2byte 0x0000
    .balign 4
.L_pool_060340A8:
    .4byte 0x0601B000
    .balign 4
DAT_060340AC:
    .2byte .L_0603405E - .L_base_0603405E
    .2byte .L_0603406E - .L_base_0603405E
    .2byte .L_0603407C - .L_base_0603405E
    .2byte .L_0603408A - .L_base_0603405E
    .2byte .L_06034098 - .L_base_0603405E
    .2byte 0x0009
