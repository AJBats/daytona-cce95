/* unused_copy_commands_to_vram: CCE's 0602CFAC-0602D07F
 * Copies both CPUs' VDP1 commands to VDP1's memory, by the SCU's DMA or the CPU's own. */
    .global unused_copy_commands_to_vram
unused_copy_commands_to_vram:
    mov.l .L_pool_0602CFFC, r0
    mov.b @(1, r0), r0
    cmp/eq #0x0, r0
    bf .L_0602D01C
    mov.w .L_wpool_0602CFF8, r7
    mov #0x7, r6
    mov.l .L_pool_0602D000, r2
    mov.l .L_pool_0602D004, r3
    mov.l .L_pool_0602D008, r4
    mov.w @r4, r4
    shll2 r4
    shll r4
    mov.l .L_pool_0602D00C, r1
    mov.l r2, @(0, r1)
    mov.l r3, @(4, r1)
    mov.l r4, @(8, r1)
    mov.l r7, @(12, r1)
    mov.l r6, @(20, r1)
    mov.l r7, @(16, r1)
    mov.l .L_pool_0602D010, r2
    mov.l .L_pool_0602D014, r3
    mov.l .L_pool_0602D018, r4
    mov.w @r4, r4
    mov.w .L_wpool_0602CFFA, r0
    sub r0, r4
    tst r4, r4
    bt/s .L_0602CFF4
    shll2 r4
    shll r4
    mov.l .L_pool_0602D00C, r1
    mov.l r2, @(0, r1)
    mov.l r3, @(4, r1)
    mov.l r4, @(8, r1)
    mov.l r7, @(12, r1)
    mov.l r6, @(20, r1)
    mov.l r7, @(16, r1)
.L_0602CFF4:
    rts
    nop
.L_wpool_0602CFF8:
    .2byte 0x0101
.L_wpool_0602CFFA:
    .2byte 0x0C00
    .balign 4
.L_pool_0602CFFC:
    .4byte main_link_state + 0x20000000
.L_pool_0602D000:
    .4byte COMMANDS
.L_pool_0602D004:
    .4byte VDP1_VRAM
.L_pool_0602D008:
    .4byte DAT_06057888 + 0x20000000
.L_pool_0602D00C:
    .4byte SCU_D0R
.L_pool_0602D010:
    .4byte COMMANDS_SLAVE
.L_pool_0602D014:
    .4byte VDP1_COMMANDS_SLAVE
.L_pool_0602D018:
    .4byte DAT_06057C88 + 0x20000000
.L_0602D01C:
    mov #-0x80, r1
    mov.l @(48, r1), r0
    mov #0x1, r0
    mov.l r0, @(48, r1)
    mov.w .L_wpool_0602D062, r2
    mov.l .L_pool_0602D068, r6
    mov.l .L_pool_0602D06C, r4
    mov.l .L_pool_0602D070, r5
    mov.w @r6, r6
    shll r6
    mov.l @(12, r1), r0
    mov #0x0, r0
    mov.l r0, @(12, r1)
    mov.l r4, @(4, r1)
    mov.l r5, @(0, r1)
    mov.l r6, @(8, r1)
    mov.l r2, @(12, r1)
    mov.l .L_pool_0602D074, r6
    mov.w @r6, r6
    mov.w .L_wpool_0602D064, r0
    sub r0, r6
    tst r6, r6
    bt/s .L_0602CFF4
    shll r6
    mov.l .L_pool_0602D078, r4
    mov.l .L_pool_0602D07C, r5
    mov.l @(28, r1), r0
    mov #0x0, r0
    mov.l r0, @(28, r1)
    mov.l r4, @(20, r1)
    mov.l r5, @(16, r1)
    mov.l r6, @(24, r1)
    mov.l r2, @(28, r1)
    rts
    nop
.L_wpool_0602D062:
    .2byte 0x5E01
.L_wpool_0602D064:
    .2byte 0x0C00
    .2byte 0x0000
    .balign 4
.L_pool_0602D068:
    .4byte DAT_06057888 + 0x20000000
.L_pool_0602D06C:
    .4byte VDP1_VRAM
.L_pool_0602D070:
    .4byte COMMANDS
.L_pool_0602D074:
    .4byte DAT_06057C88 + 0x20000000
.L_pool_0602D078:
    .4byte VDP1_COMMANDS_SLAVE
.L_pool_0602D07C:
    .4byte COMMANDS_SLAVE
