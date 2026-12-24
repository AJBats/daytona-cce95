/* unused_fill_gouraud: CCE's 06038CE6-06038D5F
 * Writes a gouraud table with the light of each of a polygon's corners. */
    .global unused_fill_gouraud
unused_fill_gouraud:
    mov.w @(144, gbr), r0
    mov.w r0, @(28, r7)
    mov r0, r1
    add #0x1, r0
    mov.w r0, @(144, gbr)
    mov.l .L_pool_06038D50, r2
    shll2 r1
    shll r1
    add r2, r1
    mov.b @(128, gbr), r0
    mov #0xE, r2
    and r0, r2
    mova DAT_06038D54, r0
    mov.w @(r0, r2), r0
    braf r0
    mov.w @(8, r10), r0
.L_base_06038D06:
.L_06038D06:
    mov.w r0, @r1
    mov.w @(8, r11), r0
    mov.w r0, @(2, r1)
    mov.w @(8, r12), r0
    mov.w r0, @(4, r1)
    mov.w @(8, r13), r0
    rts
    mov.w r0, @(6, r1)
.L_06038D16:
    mov.w r0, @r1
    mov.w r0, @(2, r1)
    mov.w @(8, r11), r0
    mov.w r0, @(4, r1)
    mov.w @(8, r12), r0
    rts
    mov.w r0, @(6, r1)
.L_06038D24:
    mov.w r0, @r1
    mov.w @(8, r11), r0
    mov.w r0, @(2, r1)
    mov.w r0, @(4, r1)
    mov.w @(8, r12), r0
    rts
    mov.w r0, @(6, r1)
.L_06038D32:
    mov.w r0, @r1
    mov.w @(8, r11), r0
    mov.w r0, @(2, r1)
    mov.w @(8, r12), r0
    mov.w r0, @(4, r1)
    rts
    mov.w r0, @(6, r1)
.L_06038D40:
    mov.w r0, @r1
    mov.w r0, @(6, r1)
    mov.w @(8, r11), r0
    mov.w r0, @(2, r1)
    mov.w @(8, r12), r0
    rts
    mov.w r0, @(4, r1)
    .2byte 0x0000
    .balign 4
.L_pool_06038D50:
    .4byte 0x0601B000
    .balign 4
DAT_06038D54:
    .2byte .L_06038D06 - .L_base_06038D06
    .2byte .L_06038D16 - .L_base_06038D06
    .2byte .L_06038D24 - .L_base_06038D06
    .2byte .L_06038D32 - .L_base_06038D06
    .2byte .L_06038D40 - .L_base_06038D06
    .2byte 0x0009
