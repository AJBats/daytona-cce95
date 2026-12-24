/* vdp1_begin_commands: CCE's 06035BE0-06035C23
 * Writes the three commands a list begins with: the window, the origin and a polygon that clears
 * the screen. What the last one is for is a guess. */
    .global vdp1_begin_commands
vdp1_begin_commands:
    mov.w .L_wpool_06035C18, r0
    mov.w r0, @(0, r4)
    mov #0x0, r0
    mov.l r0, @(12, r4)
    mov.l .L_pool_06035C20, r0
    mov.l r0, @(20, r4)
    add #0x20, r4
    mov.w .L_wpool_06035C1A, r0
    mov.w r0, @(0, r4)
    mov #0x0, r0
    mov.l r0, @(12, r4)
    add #0x20, r4
    mova DAT_06035C24, r0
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
.L_wpool_06035C18:
    .2byte 0x0008
.L_wpool_06035C1A:
    .2byte 0x000A
.L_wpool_06035C1C:
    .2byte 0x5000
.L_wpool_06035C1E:
    .2byte 0x7000
    .balign 4
.L_pool_06035C20:
    .4byte 0x015F00FF
