/* unused_fill_command: CCE's 0602E1A4-0602E287
 * Fills a polygon's VDP1 command by its kind: flat colour, flat colour lit, texture, gouraud and
 * their mixes. */
    .global unused_fill_command
unused_fill_command:
    mov.l .L_pool_0602E280, r7
    shll2 r0
    shll r0
    add r0, r7
    mov.w @(128, gbr), r0
    mov #0x1E, r1
    shlr2 r0
    shlr2 r0
    and r0, r1
    mova DAT_0602E1C0, r0
    mov.w @(r0, r1), r0
    braf r0
    nop
.L_base_0602E1BE:
    nop
    .balign 4
DAT_0602E1C0:
    .2byte .L_0602E1E0 - .L_base_0602E1BE
    .2byte .L_0602E208 - .L_base_0602E1BE
    .2byte .L_0602E228 - .L_base_0602E1BE
    .2byte .L_0602E248 - .L_base_0602E1BE
    .2byte .L_0602E258 - .L_base_0602E1BE
    .2byte .L_0602E1E0 - .L_base_0602E1BE
    .2byte .L_0602E26C - .L_base_0602E1BE
    .2byte .L_0602E1E0 - .L_base_0602E1BE
    .2byte .L_0602E1F4 - .L_base_0602E1BE
    .2byte .L_0602E1F4 - .L_base_0602E1BE
    .2byte .L_0602E228 - .L_base_0602E1BE
    .2byte .L_0602E228 - .L_base_0602E1BE
    .2byte .L_0602E1F4 - .L_base_0602E1BE
    .2byte .L_0602E1E0 - .L_base_0602E1BE
    .2byte .L_0602E228 - .L_base_0602E1BE
    .2byte .L_0602E1E0 - .L_base_0602E1BE
.L_0602E1E0:
    mov.w @(130, gbr), r0
    mov.w r0, @(6, r7)
    mov.w @(146, gbr), r0
    mov.w r0, @(0, r7)
    mov.w @(148, gbr), r0
    mov.w .L_wpool_0602E276, r1
    or r1, r0
    rts
    mov.w r0, @(4, r7)
    nop
.L_0602E1F4:
    mov.w @(130, gbr), r0
    mov.w r0, @(6, r7)
    mov.w @(146, gbr), r0
    mov.w r0, @(0, r7)
    mov.w @(148, gbr), r0
    mov.w .L_wpool_0602E278, r1
    or r1, r0
    rts
    mov.w r0, @(4, r7)
    nop
.L_0602E208:
    sts.l pr, @-r15
    bsr unused_light_normal
    mov.l @(44, r14), r4
    lds.l @r15+, pr
    mov.w .L_wpool_0602E27A, r0
    add r1, r0
    mov.w r0, @(28, r7)
    mov.w @(130, gbr), r0
    mov.w r0, @(6, r7)
    mov.w @(146, gbr), r0
    mov.w r0, @(0, r7)
    mov.w @(148, gbr), r0
    mov.w .L_wpool_0602E27C, r1
    or r1, r0
    rts
    mov.w r0, @(4, r7)
.L_0602E228:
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
    mov.w .L_wpool_0602E286, r0
    or r2, r0
    rts
    mov.w r0, @(0, r7)
.L_0602E248:
    sts.l pr, @-r15
    bsr unused_light_normal
    mov.l @(44, r14), r4
    lds.l @r15+, pr
    mov.w .L_wpool_0602E27A, r0
    add r1, r0
    bra .L_0602E228
    mov.w r0, @(28, r7)
.L_0602E258:
    mov.w @(130, gbr), r0
    mov.w r0, @(6, r7)
    mov.w @(146, gbr), r0
    mov.w r0, @(0, r7)
    mov.w @(148, gbr), r0
    mov.w .L_wpool_0602E27C, r1
    or r1, r0
    bra unused_fill_gouraud
    mov.w r0, @(4, r7)
    nop
.L_0602E26C:
    sts.l pr, @-r15
    bsr unused_fill_gouraud
    nop
    bra .L_0602E228
    lds.l @r15+, pr
.L_wpool_0602E276:
    .2byte 0x04C0
.L_wpool_0602E278:
    .2byte 0x05C0
.L_wpool_0602E27A:
    .2byte 0x01F0
.L_wpool_0602E27C:
    .2byte 0x04C4
    .2byte 0x0000
    .balign 4
.L_pool_0602E280:
    .4byte 0x0601B000
    .2byte 0x1004
.L_wpool_0602E286:
    .2byte 0x1002
