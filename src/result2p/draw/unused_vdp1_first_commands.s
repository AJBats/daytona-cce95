/* unused_vdp1_first_commands: CCE's 0602CEA0-0602CEFB
 * Writes the first VDP1 commands of a frame: the clipping, the origin, and a black rectangle over
 * the lower half. */
    .global unused_vdp1_first_commands
unused_vdp1_first_commands:
    mov.w .L_wpool_0602CEE2, r0
    mov.w r0, @(0, r4)
    mov.l .L_pool_0602CEF0, r0
    mov.l r0, @(20, r4)
    add #0x20, r4
    mov.w .L_wpool_0602CEE4, r0
    mov.w r0, @(0, r4)
    mov #0x0, r0
    mov.l r0, @(12, r4)
    add #0x20, r4
    mov.w .L_wpool_0602CEE6, r0
    mov.w r0, @(0, r4)
    mov.l .L_pool_0602CEF4, r0
    mov.l r0, @(4, r4)
    mov #0x0, r0
    mov.w r0, @(12, r4)
    mov.w r0, @(24, r4)
    mov.l .L_pool_0602CEF8, r0
    mov.w @r0, r0
    tst #0xC0, r0
    mov.w .L_wpool_0602CEE8, r0
    bt .L_0602CECE
    add #-0x2, r0
.L_0602CECE:
    mov.w r0, @(14, r4)
    mov.w r0, @(18, r4)
    mov.w .L_wpool_0602CEEA, r0
    mov.w r0, @(16, r4)
    mov.w r0, @(20, r4)
    mov.w .L_wpool_0602CEEC, r0
    mov.w r0, @(22, r4)
    mov.w r0, @(26, r4)
    rts
    add #0x20, r4
.L_wpool_0602CEE2:
    .2byte 0x0009
.L_wpool_0602CEE4:
    .2byte 0x000A
.L_wpool_0602CEE6:
    .2byte 0x0004
.L_wpool_0602CEE8:
    .2byte 0x00B6
.L_wpool_0602CEEA:
    .2byte 0x015F
.L_wpool_0602CEEC:
    .2byte 0x00DF
    .2byte 0x0000
    .balign 4
.L_pool_0602CEF0:
    .4byte 0x015F00DF
.L_pool_0602CEF4:
    .4byte 0x08C00000
.L_pool_0602CEF8:
    .4byte 0x25F80000
