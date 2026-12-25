/* unused_commands_to_vdp1: CCE's 0602FEA4-0602FF07
 * VBlank routine: copies both CPUs' commands to VDP1's memory by the SCU's DMA. */
    .global unused_commands_to_vdp1
unused_commands_to_vdp1:
    mov.w .L_wpool_0602FEE8, r7
    mov #0x7, r6
    mov.l .L_pool_0602FEEC, r2
    mov.l .L_pool_0602FEF0, r3
    mov.l .L_pool_0602FEF4, r4
    mov.w @r4, r4
    shll2 r4
    shll r4
    mov.l .L_pool_0602FEF8, r1
    mov.l r2, @(0, r1)
    mov.l r3, @(4, r1)
    mov.l r4, @(8, r1)
    mov.l r7, @(12, r1)
    mov.l r6, @(20, r1)
    mov.l r7, @(16, r1)
    mov.l .L_pool_0602FEFC, r2
    mov.l .L_pool_0602FF00, r3
    mov.l .L_pool_0602FF04, r4
    mov.w @r4, r4
    mov.w .L_wpool_0602FEEA, r0
    sub r0, r4
    tst r4, r4
    bt/s .L_0602FEE4
    shll2 r4
    shll r4
    mov.l .L_pool_0602FEF8, r1
    mov.l r2, @(0, r1)
    mov.l r3, @(4, r1)
    mov.l r4, @(8, r1)
    mov.l r7, @(12, r1)
    mov.l r6, @(20, r1)
    mov.l r7, @(16, r1)
.L_0602FEE4:
    rts
    nop
.L_wpool_0602FEE8:
    .2byte 0x0101
.L_wpool_0602FEEA:
    .2byte 0x0C00
    .balign 4
.L_pool_0602FEEC:
    .4byte COMMANDS
.L_pool_0602FEF0:
    .4byte VDP1_VRAM
.L_pool_0602FEF4:
    .4byte THROUGH + RENDER_MASTER + 0x88
.L_pool_0602FEF8:
    .4byte SCU_D0R
.L_pool_0602FEFC:
    .4byte COMMANDS_SLAVE
.L_pool_0602FF00:
    .4byte VDP1_COMMANDS_SLAVE
.L_pool_0602FF04:
    .4byte THROUGH + RENDER_SLAVE + 0x88
