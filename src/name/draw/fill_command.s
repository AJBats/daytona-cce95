/* fill_command: CCE's 06033F3C-0603401F
 * Fills a polygon's VDP1 command by its kind: flat colour, flat colour lit, texture, gouraud and
 * their mixes. */
    .global fill_command
fill_command:
    mov.l .L_pool_06034018, r7
    shll2 r0
    shll r0
    add r0, r7
    mov.w @(128, gbr), r0
    mov #0x1E, r1
    shlr2 r0
    shlr2 r0
    and r0, r1
    mova DAT_06033F58, r0
    mov.w @(r0, r1), r0
    braf r0
    nop
.L_base_06033F56:
    nop
    .balign 4
DAT_06033F58:
    .2byte .L_06033F78 - .L_base_06033F56
    .2byte .L_06033FA0 - .L_base_06033F56
    .2byte .L_06033FC0 - .L_base_06033F56
    .2byte .L_06033FE0 - .L_base_06033F56
    .2byte .L_06033FF0 - .L_base_06033F56
    .2byte .L_06033F78 - .L_base_06033F56
    .2byte .L_06034004 - .L_base_06033F56
    .2byte .L_06033F78 - .L_base_06033F56
    .2byte .L_06033F8C - .L_base_06033F56
    .2byte .L_06033F8C - .L_base_06033F56
    .2byte .L_06033FC0 - .L_base_06033F56
    .2byte .L_06033FC0 - .L_base_06033F56
    .2byte .L_06033F8C - .L_base_06033F56
    .2byte .L_06033F78 - .L_base_06033F56
    .2byte .L_06033FC0 - .L_base_06033F56
    .2byte .L_06033F78 - .L_base_06033F56
.L_06033F78:
    mov.w @(130, gbr), r0
    mov.w r0, @(6, r7)
    mov.w @(146, gbr), r0
    mov.w r0, @(0, r7)
    mov.w @(148, gbr), r0
    mov.w .L_wpool_0603400E, r1
    or r1, r0
    rts
    mov.w r0, @(4, r7)
    nop
.L_06033F8C:
    mov.w @(130, gbr), r0
    mov.w r0, @(6, r7)
    mov.w @(146, gbr), r0
    mov.w r0, @(0, r7)
    mov.w @(148, gbr), r0
    mov.w .L_wpool_06034010, r1
    or r1, r0
    rts
    mov.w r0, @(4, r7)
    nop
.L_06033FA0:
    sts.l pr, @-r15
    bsr light_normal
    mov.l @(44, r14), r4
    lds.l @r15+, pr
    mov.w .L_wpool_06034012, r0
    add r1, r0
    mov.w r0, @(28, r7)
    mov.w @(130, gbr), r0
    mov.w r0, @(6, r7)
    mov.w @(146, gbr), r0
    mov.w r0, @(0, r7)
    mov.w @(148, gbr), r0
    mov.w .L_wpool_06034014, r1
    or r1, r0
    rts
    mov.w r0, @(4, r7)
.L_06033FC0:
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
    mov.w .L_wpool_0603401E, r0
    or r2, r0
    rts
    mov.w r0, @(0, r7)
.L_06033FE0:
    sts.l pr, @-r15
    bsr light_normal
    mov.l @(44, r14), r4
    lds.l @r15+, pr
    mov.w .L_wpool_06034012, r0
    add r1, r0
    bra .L_06033FC0
    mov.w r0, @(28, r7)
.L_06033FF0:
    mov.w @(130, gbr), r0
    mov.w r0, @(6, r7)
    mov.w @(146, gbr), r0
    mov.w r0, @(0, r7)
    mov.w @(148, gbr), r0
    mov.w .L_wpool_06034014, r1
    or r1, r0
    bra fill_gouraud
    mov.w r0, @(4, r7)
    nop
.L_06034004:
    sts.l pr, @-r15
    bsr fill_gouraud
    nop
    bra .L_06033FC0
    lds.l @r15+, pr
.L_wpool_0603400E:
    .2byte 0x04C0
.L_wpool_06034010:
    .2byte 0x05C0
.L_wpool_06034012:
    .2byte 0x01F0
.L_wpool_06034014:
    .2byte 0x04C4
    .2byte 0x0000
    .balign 4
.L_pool_06034018:
    .4byte 0x0601B000
    .2byte 0x1004
.L_wpool_0603401E:
    .2byte 0x1002
