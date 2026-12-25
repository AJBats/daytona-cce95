/* unused_vdp1_begin_commands: CCE's 0602FE48-0602FE8B
 * Writes the three commands a list begins with: the window, the origin and a polygon that clears
 * the screen. What the last one is for is a guess. */
    .global unused_vdp1_begin_commands
unused_vdp1_begin_commands:
    mov.w .L_wpool_0602FE80, r0
    mov.w r0, @(0, r4)
    mov #0x0, r0
    mov.l r0, @(12, r4)
    mov.l .L_pool_0602FE88, r0
    mov.l r0, @(20, r4)
    add #0x20, r4
    mov.w .L_wpool_0602FE82, r0
    mov.w r0, @(0, r4)
    mov #0x0, r0
    mov.l r0, @(12, r4)
    add #0x20, r4
    mova DAT_0602FE8C, r0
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
.L_wpool_0602FE80:
    .2byte 0x0008
.L_wpool_0602FE82:
    .2byte 0x000A
.L_wpool_0602FE84:
    .2byte 0x5000
.L_wpool_0602FE86:
    .2byte 0x7000
    .balign 4
.L_pool_0602FE88:
    .4byte 0x015F00FF
