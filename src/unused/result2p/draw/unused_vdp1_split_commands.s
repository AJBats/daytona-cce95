/* unused_vdp1_split_commands: CCE's 0602CF50-0602CF93
 * Writes the split screen's own VDP1 commands: whole-screen clipping, the origin and a polygon. */
    .global unused_vdp1_split_commands
unused_vdp1_split_commands:
    mov.w .L_wpool_0602CF88, r0
    mov.w r0, @(0, r4)
    mov #0x0, r0
    mov.l r0, @(12, r4)
    mov.l .L_pool_0602CF90, r0
    mov.l r0, @(20, r4)
    add #0x20, r4
    mov.w .L_wpool_0602CF8A, r0
    mov.w r0, @(0, r4)
    mov #0x0, r0
    mov.l r0, @(12, r4)
    add #0x20, r4
    mova DAT_0602CF94, r0
    mov r0, r1
    mov.l @r1+, r0
    mov.l r0, @(0, r4)
    mov.l @r1+, r0
    mov.l r0, @(4, r4)
    mov.l @r1+, r0
    mov.l r0, @(12, r4)
    mov.l @r1+, r0
    mov.l r0, @(16, r4)
    mov.l @r1+, r0
    mov.l r0, @(20, r4)
    mov.l @r1+, r0
    mov.l r0, @(24, r4)
    rts
    add #0x20, r4
.L_wpool_0602CF88:
    .2byte 0x0008
.L_wpool_0602CF8A:
    .2byte 0x000A
.L_wpool_0602CF8C:
    .2byte 0x5000
.L_wpool_0602CF8E:
    .2byte 0x7000
    .balign 4
.L_pool_0602CF90:
    .4byte 0x015F00DF
