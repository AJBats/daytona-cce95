/* unused_fill_command: CCE's 06038BE4-06038CC7
 * Fills a polygon's VDP1 command by its kind: flat colour, flat colour lit, texture, gouraud and
 * their mixes. */
    .global unused_fill_command
unused_fill_command:
    mov.l .L_pool_06038CC0, r7
    shll2 r0
    shll r0
    add r0, r7
    mov.w @(128, gbr), r0
    mov #0x1E, r1
    shlr2 r0
    shlr2 r0
    and r0, r1
    mova DAT_06038C00, r0
    mov.w @(r0, r1), r0
    braf r0
    nop
.L_base_06038BFE:
    nop
    .balign 4
DAT_06038C00:
    .2byte .L_06038C20 - .L_base_06038BFE
    .2byte .L_06038C48 - .L_base_06038BFE
    .2byte .L_06038C68 - .L_base_06038BFE
    .2byte .L_06038C88 - .L_base_06038BFE
    .2byte .L_06038C98 - .L_base_06038BFE
    .2byte .L_06038C20 - .L_base_06038BFE
    .2byte .L_06038CAC - .L_base_06038BFE
    .2byte .L_06038C20 - .L_base_06038BFE
    .2byte .L_06038C34 - .L_base_06038BFE
    .2byte .L_06038C34 - .L_base_06038BFE
    .2byte .L_06038C68 - .L_base_06038BFE
    .2byte .L_06038C68 - .L_base_06038BFE
    .2byte .L_06038C34 - .L_base_06038BFE
    .2byte .L_06038C20 - .L_base_06038BFE
    .2byte .L_06038C68 - .L_base_06038BFE
    .2byte .L_06038C20 - .L_base_06038BFE
.L_06038C20:
    mov.w @(130, gbr), r0
    mov.w r0, @(6, r7)
    mov.w @(146, gbr), r0
    mov.w r0, @(0, r7)
    mov.w @(148, gbr), r0
    mov.w .L_wpool_06038CB6, r1
    or r1, r0
    rts
    mov.w r0, @(4, r7)
    nop
.L_06038C34:
    mov.w @(130, gbr), r0
    mov.w r0, @(6, r7)
    mov.w @(146, gbr), r0
    mov.w r0, @(0, r7)
    mov.w @(148, gbr), r0
    mov.w .L_wpool_06038CB8, r1
    or r1, r0
    rts
    mov.w r0, @(4, r7)
    nop
.L_06038C48:
    sts.l pr, @-r15
    bsr unused_light_normal
    mov.l @(44, r14), r4
    lds.l @r15+, pr
    mov.w .L_wpool_06038CBA, r0
    add r1, r0
    mov.w r0, @(28, r7)
    mov.w @(130, gbr), r0
    mov.w r0, @(6, r7)
    mov.w @(146, gbr), r0
    mov.w r0, @(0, r7)
    mov.w @(148, gbr), r0
    mov.w .L_wpool_06038CBC, r1
    or r1, r0
    rts
    mov.w r0, @(4, r7)
.L_06038C68:
    mov.w @(130, gbr), r0
    mov.l @(40, r14), r1
    add r0, r1
    mov.l @(0, r1), r2
    mov.l @(148, gbr), r0
    or r2, r0
    mov.l r0, @(4, r7)
    mov.l @(4, r1), r0
    mov.l r0, @(8, r7)
    mov.b @(128, gbr), r0
    mov #0x30, r2
    and r0, r2
    mov.w .L_wpool_06038CC6, r0
    or r2, r0
    rts
    mov.w r0, @(0, r7)
.L_06038C88:
    sts.l pr, @-r15
    bsr unused_light_normal
    mov.l @(44, r14), r4
    lds.l @r15+, pr
    mov.w .L_wpool_06038CBA, r0
    add r1, r0
    bra .L_06038C68
    mov.w r0, @(28, r7)
.L_06038C98:
    mov.w @(130, gbr), r0
    mov.w r0, @(6, r7)
    mov.w @(146, gbr), r0
    mov.w r0, @(0, r7)
    mov.w @(148, gbr), r0
    mov.w .L_wpool_06038CBC, r1
    or r1, r0
    bra unused_fill_gouraud
    mov.w r0, @(4, r7)
    nop
.L_06038CAC:
    sts.l pr, @-r15
    bsr unused_fill_gouraud
    nop
    bra .L_06038C68
    lds.l @r15+, pr
.L_wpool_06038CB6:
    .2byte 0x04C0
.L_wpool_06038CB8:
    .2byte 0x05C0
.L_wpool_06038CBA:
    .2byte 0x01F0
.L_wpool_06038CBC:
    .2byte 0x04C4
    .2byte 0x0000
    .balign 4
.L_pool_06038CC0:
    .4byte 0x0601B000
    .2byte 0x1004
.L_wpool_06038CC6:
    .2byte 0x1002
