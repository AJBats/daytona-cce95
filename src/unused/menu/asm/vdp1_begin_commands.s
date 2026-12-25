/* vdp1_begin_commands: CCE's 0603A888-0603A8CB
 * The same code as the name program's vdp1_begin_commands.
 * Nothing in the program leads here. */
    .global vdp1_begin_commands
vdp1_begin_commands:
    mov.w .L_wpool_0603A8C0, r0
    mov.w r0, @(0, r4)
    mov #0x0, r0
    mov.l r0, @(12, r4)
    mov.l .L_pool_0603A8C8, r0
    mov.l r0, @(20, r4)
    add #0x20, r4
    mov.w .L_wpool_0603A8C2, r0
    mov.w r0, @(0, r4)
    mov #0x0, r0
    mov.l r0, @(12, r4)
    add #0x20, r4
    mova DAT_0603A8CC, r0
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
.L_wpool_0603A8C0:
    .2byte 0x0008
.L_wpool_0603A8C2:
    .2byte 0x000A
.L_wpool_0603A8C4:
    .2byte 0x5000
.L_wpool_0603A8C6:
    .2byte 0x7000
    .balign 4
.L_pool_0603A8C8:
    .4byte 0x015F00FF
