/* commands_to_vdp1: CCE's 06035C3C-06035C9F
 * VBlank routine: copies both CPUs' commands to VDP1's memory by the SCU's DMA. */
    .global commands_to_vdp1
commands_to_vdp1:
    mov.w .L_wpool_06035C80, r7
    mov #0x7, r6
    mov.l .L_pool_06035C84, r2
    mov.l .L_pool_06035C88, r3
    mov.l .L_pool_06035C8C, r4
    mov.w @r4, r4
    shll2 r4
    shll r4
    mov.l .L_pool_06035C90, r1
    mov.l r2, @(0, r1)
    mov.l r3, @(4, r1)
    mov.l r4, @(8, r1)
    mov.l r7, @(12, r1)
    mov.l r6, @(20, r1)
    mov.l r7, @(16, r1)
    mov.l .L_pool_06035C94, r2
    mov.l .L_pool_06035C98, r3
    mov.l .L_pool_06035C9C, r4
    mov.w @r4, r4
    mov.w .L_wpool_06035C82, r0
    sub r0, r4
    tst r4, r4
    bt/s .L_06035C7C
    shll2 r4
    shll r4
    mov.l .L_pool_06035C90, r1
    mov.l r2, @(0, r1)
    mov.l r3, @(4, r1)
    mov.l r4, @(8, r1)
    mov.l r7, @(12, r1)
    mov.l r6, @(20, r1)
    mov.l r7, @(16, r1)
.L_06035C7C:
    rts
    nop
.L_wpool_06035C80:
    .2byte 0x0101
.L_wpool_06035C82:
    .2byte 0x0C00
    .balign 4
.L_pool_06035C84:
    .4byte 0x0601B000
.L_pool_06035C88:
    .4byte 0x25C00000
.L_pool_06035C8C:
    .4byte 0x26057888
.L_pool_06035C90:
    .4byte 0x25FE0000
.L_pool_06035C94:
    .4byte 0x06021000
.L_pool_06035C98:
    .4byte 0x25C06000
.L_pool_06035C9C:
    .4byte 0x26057C88
